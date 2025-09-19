<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>前端部署教程 - 小白指南</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        body {
            background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
            color: #333;
            line-height: 1.6;
            padding: 20px;
        }
        
        .container {
            max-width: 1000px;
            margin: 0 auto;
            background: white;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
            overflow: hidden;
        }
        
        header {
            background: linear-gradient(135deg, #2a4b8c 0%, #4e73df 100%);
            color: white;
            padding: 30px 20px;
            text-align: center;
        }
        
        h1 {
            font-size: 2.5rem;
            margin-bottom: 15px;
        }
        
        .subtitle {
            font-size: 1.2rem;
            opacity: 0.9;
        }
        
        .content {
            padding: 30px;
        }
        
        .section {
            margin-bottom: 40px;
        }
        
        h2 {
            color: #2a4b8c;
            margin-bottom: 15px;
            padding-bottom: 10px;
            border-bottom: 2px solid #eaeaea;
            display: flex;
            align-items: center;
        }
        
        h2 i {
            margin-right: 10px;
            background: #4e73df;
            color: white;
            width: 40px;
            height: 40px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        
        .step {
            background: #f8f9fc;
            border-left: 4px solid #4e73df;
            padding: 20px;
            margin-bottom: 20px;
            border-radius: 0 8px 8px 0;
        }
        
        h3 {
            color: #2a4b8c;
            margin-bottom: 10px;
            display: flex;
            align-items: center;
        }
        
        h3 .number {
            background: #4e73df;
            color: white;
            width: 30px;
            height: 30px;
            border-radius: 50%;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            margin-right: 10px;
            font-size: 0.9rem;
        }
        
        p {
            margin-bottom: 15px;
        }
        
        .code {
            background: #2e3a59;
            color: #f8f9fc;
            padding: 15px;
            border-radius: 8px;
            margin: 15px 0;
            font-family: 'Courier New', monospace;
            overflow-x: auto;
        }
        
        .platforms {
            display: flex;
            flex-wrap: wrap;
            gap: 20px;
            margin: 20px 0;
        }
        
        .platform {
            flex: 1;
            min-width: 300px;
            background: white;
            border-radius: 10px;
            padding: 20px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
            border: 1px solid #eaeaea;
        }
        
        .platform h3 {
            color: #2a4b8c;
            margin-bottom: 15px;
            text-align: center;
        }
        
        .platform-logo {
            text-align: center;
            font-size: 2.5rem;
            margin-bottom: 15px;
            color: #2a4b8c;
        }
        
        .features {
            display: flex;
            flex-wrap: wrap;
            gap: 15px;
            margin: 20px 0;
        }
        
        .feature {
            flex: 1;
            min-width: 200px;
            background: #f8f9fc;
            padding: 20px;
            border-radius: 10px;
            text-align: center;
        }
        
        .feature i {
            font-size: 2rem;
            color: #4e73df;
            margin-bottom: 15px;
        }
        
        footer {
            text-align: center;
            padding: 20px;
            background: #2a4b8c;
            color: white;
        }
        
        @media (max-width: 768px) {
            h1 {
                font-size: 2rem;
            }
            
            .platform {
                min-width: 100%;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <header>
            <h1>前端部署教程</h1>
            <p class="subtitle">小白也能看懂的前端项目部署指南</p>
        </header>
        
        <div class="content">
            <div class="section">
                <h2><i class="fas fa-lightbulb"></i> 部署前准备</h2>
                
                <div class="step">
                    <h3><span class="number">1</span>准备好您的前端文件</h3>
                    <p>确保您已经完成了前端项目的开发，并且所有文件都保存在一个文件夹中。通常包括：</p>
                    <ul>
                        <li>index.html (主页面文件)</li>
                        <li>CSS 文件 (样式文件)</li>
                        <li>JavaScript 文件 (交互功能)</li>
                        <li>Images 文件夹 (图片资源)</li>
                    </ul>
                </div>
                
                <div class="step">
                    <h3><span class="number">2</span>测试本地运行</h3>
                    <p>在部署之前，请确保您的网站在本地可以正常运行：</p>
                    <div class="code">
                        # 在项目文件夹中启动本地服务器<br>
        python -m http.server 8000
                    </div>
                    <p>然后在浏览器中访问 <a href="http://localhost:8000" target="_blank">http://localhost:8000</a> 查看效果。</p>
                </div>
            </div>
            
            <div class="section">
                <h2><i class="fas fa-cloud-upload-alt"></i> 选择部署平台</h2>
                <p>以下是几种适合小白使用的前端部署平台：</p>
                
                <div class="platforms">
                    <div class="platform">
                        <div class="platform-logo"><i class="fab fa-github"></i></div>
                        <h3>GitHub Pages</h3>
                        <p>完全免费的静态网站托管服务，适合个人项目和小型网站。</p>
                        <p><strong>优点：</strong>免费、与GitHub集成、简单易用</p>
                        <p><strong>限制：</strong>每月流量限制、不支持后端代码</p>
                    </div>
                    
                    <div class="platform">
                        <div class="platform-logo"><i class="fab fa-netlify"></i></div>
                        <h3>Netlify</h3>
                        <p>提供持续部署、HTTPS、自定义域名等功能的现代部署平台。</p>
                        <p><strong>优点：</strong>免费层足够使用、自动部署、支持表单处理</p>
                        <p><strong>限制：</strong>免费版构建时间有限</p>
                    </div>
                    
                    <div class="platform">
                        <div class="platform-logo"><i class="fab fa-vercel"></i></div>
                        <h3>Vercel</h3>
                        <p>专为前端框架优化的部署平台，特别适合React、Vue等现代项目。</p>
                        <p><strong>优点：</strong>极快的部署速度、优秀的性能优化</p>
                        <p><strong>限制：</strong>主要针对前端框架优化</p>
                    </div>
                </div>
            </div>
            
            <div class="section">
                <h2><i class="fas fa-code"></i> GitHub Pages 部署步骤</h2>
                
                <div class="step">
                    <h3><span class="number">1</span>创建GitHub账户和仓库</h3>
                    <p>如果您还没有GitHub账户，请先<a href="https://github.com/signup" target="_blank">注册</a>。</p>
                    <p>然后创建一个新的仓库（Repository），名称格式为：<strong>用户名.github.io</strong></p>
                </div>
                
                <div class="step">
                    <h3><span class="number">2</span>上传文件到仓库</h3>
                    <p>将您的前端文件上传到刚创建的仓库中：</p>
                    <div class="code">
        # 如果您熟悉Git，可以使用以下命令<br>
        git init<br>
        git add .<br>
        git commit -m "首次提交"<br>
        git branch -M main<br>
        git remote add origin https://github.com/用户名/用户名.github.io.git<br>
        git push -u origin main
                    </div>
                    <p>或者直接在GitHub网站上通过拖放方式上传文件。</p>
                </div>
                
                <div class="step">
                    <h3><span class="number">3</span>访问您的网站</h3>
                    <p>上传完成后，等待几分钟，然后访问：<strong>https://用户名.github.io</strong></p>
                    <p>您的网站现在已经上线了！</p>
                </div>
            </div>
            
            <div class="section">
                <h2><i class="fas fa-cogs"></i> 高级设置</h2>
                
                <div class="step">
                    <h3><span class="number">1</span>自定义域名</h3>
                    <p>如果您有自己的域名，可以将其指向您的GitHub Pages网站：</p>
                    <p>在您的仓库设置中，找到"Pages"设置，添加您的自定义域名。</p>
                    <p>然后在您的域名注册商处添加CNAME记录，指向您的用户名.github.io。</p>
                </div>
                
                <div class="step">
                    <h3><span class="number">2</span>启用HTTPS</h3>
                    <p>大多数现代部署平台默认提供HTTPS支持。</p>
                    <p>在GitHub Pages设置中，勾选"Enforce HTTPS"选项即可。</p>
                </div>
            </div>
            
            <div class="section">
                <h2><i class="fas fa-question-circle"></i> 常见问题解决</h2>
                
                <div class="features">
                    <div class="feature">
                        <i class="fas fa-exclamation-triangle"></i>
                        <h3>页面显示404错误</h3>
                        <p>确保您的入口文件名为index.html，并且位于仓库的根目录。</p>
                    </div>
                    
                    <div class="feature">
                        <i class="fas fa-image"></i>
                        <h3>图片无法显示</h3>
                        <p>检查图片路径是否正确，建议使用相对路径而不是绝对路径。</p>
                    </div>
                    
                    <div class="feature">
                        <i class="fas fa-link"></i>
                        <h3>CSS/JS加载失败</h3>
                        <p>检查文件路径，确保在HTML中引用的路径与实际文件位置一致。</p>
                    </div>
                </div>
            </div>
        </div>
        
        <footer>
            <p>© 2023 前端部署教程 - 专为小白设计</p>
            <p>如有问题，请查看官方文档或访问相关社区寻求帮助</p>
        </footer>
    </div>
</body>
</html>
