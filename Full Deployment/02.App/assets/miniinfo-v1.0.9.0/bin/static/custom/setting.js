(function(global){
    //全局配置
    global.UML = {
        apiPrefix: "/api/v1",
        setSrcQuery: function (e, q) {
            var src = e.attr("src");
            var p = src.indexOf('?');
            if (p >= 0) {
                src = src.substr(0, p);
            }
            e.attr("src", src + "?" + q)
        },
        urlParam : function(name){
            var results = new RegExp('[\?&]' + name + '=([^&#]*)').exec(window.location.href);
            if (results==null) {
                return 0;
            }
            return decodeURIComponent(results[1]) || 0;
        }
    };
    //http拦截器
    $.ajaxSetup({
        complete:function(xhr, statusText) {
            if ( statusText == "success") {
                let access_token =  xhr.getResponseHeader("Authorization");
                sessionStorage.setItem("Authorization", access_token);
            }
        },
        beforeSend:function(xhr) {
            let access_token = sessionStorage.getItem("Authorization");
            xhr.setRequestHeader('Authorization', access_token);
            xhr.setRequestHeader('AjaxRequest', 1);
        },
        statusCode: {
            404: function () {
                alert('数据获取/输入失败，没有此服务。404');
            },
            401: function (e) {
                console.log('会话token校验失败。401');
                window.location.href = e.responseJSON?e.responseJSON.toUrl:'/login';
            },
        }
    });
})( typeof window !== "undefined" ? window : this );