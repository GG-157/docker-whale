# 第一尝试：使用docker.m.daocloud.io镜像
FROM docker.m.daocloud.io/library/busybox:latest

# 创建自定义HTML页面
RUN echo '<!DOCTYPE html>' > /index.html
RUN echo '<html><head><meta charset="UTF-8">' >> /index.html
RUN echo '<title>北邮Docker实验 - 多源回退测试</title>' >> /index.html
RUN echo '<style>' >> /index.html
RUN echo 'body { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); min-height: 100vh; margin: 0; display: flex; justify-content: center; align-items: center; }' >> /index.html
RUN echo '.card { background: rgba(255, 255, 255, 0.95); padding: 40px; border-radius: 15px; box-shadow: 0 20px 60px rgba(0,0,0,0.3); text-align: center; max-width: 600px; }' >> /index.html
RUN echo 'h1 { color: #1890ff; font-size: 2.5em; margin-bottom: 20px; }' >> /index.html
RUN echo 'h2 { color: #333; font-size: 1.5em; margin-bottom: 30px; }' >> /index.html
RUN echo '.info { background: #f8f9fa; padding: 20px; border-radius: 10px; margin: 20px 0; text-align: left; }' >> /index.html
RUN echo '.success { color: #52c41a; font-weight: bold; font-size: 1.2em; }' >> /index.html
RUN echo '.warning { color: #faad14; font-weight: bold; }' >> /index.html
RUN echo '</style></head>' >> /index.html
RUN echo '<body>' >> /index.html
RUN echo '<div class="card">' >> /index.html
RUN echo '<h1>北京邮电大学</h1>' >> /index.html
RUN echo '<h2>计算机学院 - Docker镜像源测试</h2>' >> /index.html
RUN echo '<div class="info">' >> /index.html
RUN echo '<p><span class="success">✅ 镜像源测试成功</span></p>' >> /index.html
RUN echo '<p><strong>使用的镜像源：</strong>docker.m.daocloud.io</p>' >> /index.html
RUN echo '<p><strong>基础镜像：</strong>busybox:latest</p>' >> /index.html
RUN echo '<p><strong>测试时间：</strong>$(date)</p>' >> /index.html
RUN echo '<p class="warning">注：如果看到此页面，说明道客云镜像源可用</p>' >> /index.html
RUN echo '</div>' >> /index.html
RUN echo '<p>阿里云ECI部署实验 - 镜像源可用性测试</p>' >> /index.html
RUN echo '</div>' >> /index.html
RUN echo '</body></html>' >> /index.html

# 暴露80端口
EXPOSE 80

# 启动内置HTTP服务器
CMD ["httpd", "-f", "-h", "/", "-p", "80"]
