# 使用阿里云镜像源的基础镜像
FROM registry.cn-hangzhou.aliyuncs.com/library/nginx:alpine

# 复制自定义网页
COPY index.html /usr/share/nginx/html/

# 暴露端口
EXPOSE 80

# 启动Nginx
CMD ["nginx", "-g", "daemon off;"]
