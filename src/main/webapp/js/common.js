// 这个文件里放一些公共代码

// 加上一个逻辑，通过 GET /login 这个接口来获取到当前的登录状态
function getUserInfo() {
    $.ajax({
        type: 'get',
        url: 'login',
        success:function(body){
            //判定此处的 body 是不是一个有效的 user 对象（userId是否非0）
            if(body.userId && body.userId > 0) {
                //登录成功，不做处理
                console.log("当前用户登录成功！用户名：" + body.username);

                //根据当前用户登录的情况，把当前用户名设置到界面上（博客列表页的左边信息部分）
                changeUserName(body.username);

                getAuthorInfo(body);
            } else {
                //登录失败
                //让前端页面，跳转到哦 login.html
                alert("当前您尚未登录！请登录后自访问博客列表！");
                location.assign('blog_login.jsp');
            }
        },
        error:function() {
            alert("当前您尚未登录！请登录后再访问博客列表！");
            location.assign('blog_login.jsp');
        }
    });
}
getUserInfo();

//修改用户名，填入列表页的登录用户信息区域的名字里
function changeUserName(username) {
    // .card>h3：通过类名 card 找到card，再找到里面的h3标签。再用innerHTML放入
    let h3 = document.querySelector('.card>h3');
    h3.innerHTML = username;
}

// 从服务器获取一下当前博客的作者信息，并显示到界面上
// 参数 user 就是刚才从服务器拿到的当前登录用户的信息。
function getAuthorInfo(user) {
    $.ajax({
        type:'get',
        url:'authorInfo' + location.search,
        success:function(body) {
            //此处的 body，就是服务器返回的 User 对象，是文章的作者信息
            if(body.username) {
                //如果响应中的 username 存在，就把这个值设置到界面上
                // changeUserName(body.username);

                if(body.username == user.username) {
                    //作者和登录的用户是一个人，则显示 “删除按钮”
                    let navDiv = document.querySelector('.nav');
                    let a = document.createElement('a');
                    a.innerHTML = '删除';
                    //期望点击删除，构造一个形如 blogDelete?blogId=6 这样的请求
                    a.href = 'deleteblog' + location.search;
                    navDiv.appendChild(a);
                }
            } else {
                console.log("获取作者信息失败！" + body.reason);
            }
        }
    });
}