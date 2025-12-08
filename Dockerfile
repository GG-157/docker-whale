# 使用官方Nginx镜像
FROM nginx:alpine

# 复制自定义网页
COPY index.html /usr/share/nginx/html/

# 暴露端口
EXPOSE 80

# 启动Nginx
CMD ["nginx", "-g", "daemon off;"]
