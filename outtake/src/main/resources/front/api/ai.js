function sendChatApi(data) {
    return $axios({
        'url': '/ai/chat',
        'method': 'post',
        data
    })
}