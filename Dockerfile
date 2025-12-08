# 使用极简的busybox镜像（极小，几乎100%能拉取）
FROM busybox:latest

# 创建静态HTML文件（内联生成，无需额外文件）
RUN echo '<!DOCTYPE html>' > /index.html
RUN echo '<html><head><title>北邮Docker实验</title>' >> /index.html
RUN echo '<style>' >> /index.html
RUN echo 'body { font-family: Arial, sans-serif; text-align: center; padding-top: 100px; }' >> /index.html
RUN echo '.card { background: white; padding: 30px; border-radius: 10px; display: inline-block; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }' >> /index.html
RUN echo 'h1 { color: #1890ff; }' >> /index.html
RUN echo '</style></head>' >> /index.html
RUN echo '<body style="background: #f5f5f5;">' >> /index.html
RUN echo '<div class="card">' >> /index.html
RUN echo '<h1>✅ ECI自定义镜像构建成功</h1>' >> /index.html
RUN echo '<p>北京邮电大学 Docker部署实验</p>' >> /index.html
RUN echo '<p>镜像：busybox:latest</p>' >> /index.html
RUN echo '<p>大小：~1.2MB</p>' >> /index.html
RUN echo '<p>构建方式：内联HTML，无需额外文件</p>' >> /index.html
RUN echo '</div></body></html>' >> /index.html

# 暴露端口
EXPOSE 80

# 启动简单的HTTP服务器
CMD ["httpd", "-f", "-h", "/", "-p", "80"]
