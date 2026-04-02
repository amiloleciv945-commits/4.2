package top.controller;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.*;
import org.springframework.http.client.SimpleClientHttpRequestFactory;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.client.RestTemplate;
import top.common.BaseContext;
import top.common.R;
import top.entity.OrderDetail;
import top.entity.Orders;
import top.service.OrderDetailService;
import top.service.OrdersService;

import java.util.*;
import java.util.stream.Collectors;

/**
 * 智能 AI 饮食助手控制器
 */
@RestController
@RequestMapping("/ai")
@Slf4j
public class AIController {

    @Autowired
    private OrdersService ordersService;

    @Autowired
    private OrderDetailService orderDetailService;

    // TODO: 替换为您真实的 API KEY
    private final String API_URL = "https://api.deepseek.com/chat/completions";
    private final String API_KEY = "sk-bced2b807a594677875653640ada73a2";

    @PostMapping("/chat")
    public R<String> chat(@RequestBody Map<String, String> params) {
        String userMessage = params.get("content");
        Long userId = BaseContext.getCurrentId(); //

        if (userMessage == null || userMessage.isEmpty()) {
            return R.error("你想问什么呢？ "); //
        }

        log.info("AI 助手接收到来自用户 {} 的咨询: {}", userId, userMessage);

        // 1. 获取历史饮食背景信息
        String historyContext = getOrderHistoryContext(userId);

        // 2. 设置系统提示词
        String systemPrompt = "你是一个专业的校园营养师助手。下面是用户的最近饮食记录：" + historyContext +
                "。请根据该背景和用户提出的问题，提供专业且暖心的建议。";

        // 3. 调用 AI 接口
        return callAiModel(systemPrompt, userMessage);
    }

    /**
     * 获取用户历史订单摘要，用于作为 AI 的背景参考
     */
    private String getOrderHistoryContext(Long userId) {
        try {
            LambdaQueryWrapper<Orders> queryWrapper = new LambdaQueryWrapper<>();
            queryWrapper.eq(Orders::getUserId, userId).orderByDesc(Orders::getOrderTime).last("limit 5"); //
            List<Orders> orders = ordersService.list(queryWrapper);

            if (orders == null || orders.isEmpty()) {
                return "尚无历史消费记录";
            }

            StringBuilder sb = new StringBuilder();
            for (Orders order : orders) {
                LambdaQueryWrapper<OrderDetail> detailWrapper = new LambdaQueryWrapper<>();
                detailWrapper.eq(OrderDetail::getOrderId, order.getId()); //
                List<OrderDetail> details = orderDetailService.list(detailWrapper);
                String itemNames = details.stream().map(OrderDetail::getName).collect(Collectors.joining(","));
                sb.append("[").append(itemNames).append("] ");
            }
            return sb.toString();
        } catch (Exception e) {
            log.error("获取订单背景失败: {}", e.getMessage());
            return "背景数据加载失败";
        }
    }

    /**
     * 构建 RestTemplate 并设置超时，执行 API 调用 (Java 8 兼容)
     */
    private R<String> callAiModel(String systemPrompt, String userMsg) {
        // 配置超时工厂
        SimpleClientHttpRequestFactory factory = new SimpleClientHttpRequestFactory();
        factory.setConnectTimeout(5000);  // 5s 连接超时
        factory.setReadTimeout(60000);    // 60s 读取超时 (解决 AI 生成慢导致的第一遍失败)

        RestTemplate restTemplate = new RestTemplate(factory);

        // 构造请求 Body (兼容 Java 8)
        Map<String, Object> requestBody = new HashMap<>();
        requestBody.put("model", "deepseek-chat");

        List<Map<String, String>> messages = new ArrayList<>();

        Map<String, String> sysMsgMap = new HashMap<>();
        sysMsgMap.put("role", "system");
        sysMsgMap.put("content", systemPrompt);
        messages.add(sysMsgMap);

        Map<String, String> userMsgMap = new HashMap<>();
        userMsgMap.put("role", "user");
        userMsgMap.put("content", userMsg);
        messages.add(userMsgMap);

        requestBody.put("messages", messages);

        // 设置请求头
        HttpHeaders headers = new HttpHeaders();
        headers.setContentType(MediaType.APPLICATION_JSON);
        headers.set("Authorization", "Bearer " + API_KEY);

        try {
            log.info("正在发送请求至 DeepSeek API...");
            HttpEntity<Map<String, Object>> entity = new HttpEntity<>(requestBody, headers);
            ResponseEntity<Map> response = restTemplate.postForEntity(API_URL, entity, Map.class);

            Map body = response.getBody();
            if (body != null && body.containsKey("choices")) {
                List choices = (List) body.get("choices");
                if (choices != null && !choices.isEmpty()) {
                    Map choice = (Map) choices.get(0);
                    Map message = (Map) choice.get("message");
                    return R.success((String) message.get("content")); //
                }
            }
            return R.error("AI 响应异常：数据解析失败");
        } catch (Exception e) {
            log.error("AI 接口调用极度异常! 错误信息: {}", e.getMessage());
            // 如果报错包含 402，说明是余额/充值问题
            return R.error("服务稍忙，请重试 (" + e.getMessage() + ")");
        }
    }
}