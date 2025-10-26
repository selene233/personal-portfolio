#!/usr/bin/env python3

import http.server
import socketserver
import sys
import os
import socket

# 获取本机IP地址
def get_local_ip():
    try:
        # 创建一个UDP套接字来获取本地IP
        s = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
        # 连接到一个外部地址（不会实际发送数据）
        s.connect(('8.8.8.8', 80))
        local_ip = s.getsockname()[0]
        s.close()
        return local_ip
    except Exception:
        return '127.0.0.1'

# 设置端口
PORT = 8000

# 获取当前目录
Handler = http.server.SimpleHTTPRequestHandler

# 设置工作目录为当前脚本所在目录
sys.path[0] = os.path.dirname(os.path.abspath(__file__))

# 创建服务器
try:
    with socketserver.TCPServer(('', PORT), Handler) as httpd:
        local_ip = get_local_ip()
        print(f"\n个人介绍网页服务器已启动！")
        print(f"\n在浏览器中访问以下地址查看网页：")
        print(f"本地访问: http://127.0.0.1:{PORT}")
        print(f"局域网访问: http://{local_ip}:{PORT}")
        print(f"\n将局域网访问地址分享给其他人，他们就可以查看你的个人介绍网页了。")
        print(f"\n按 Ctrl+C 停止服务器。")
        # 启动服务器
        httpd.serve_forever()
except KeyboardInterrupt:
    print("\n服务器已停止。")
except Exception as e:
    print(f"启动服务器时出错: {e}")
    print(f"尝试使用其他端口...")
    # 尝试使用其他端口
    for i in range(1, 10):
        try:
            new_port = PORT + i
            with socketserver.TCPServer(('', new_port), Handler) as httpd:
                local_ip = get_local_ip()
                print(f"\n个人介绍网页服务器已启动！")
                print(f"\n在浏览器中访问以下地址查看网页：")
                print(f"本地访问: http://127.0.0.1:{new_port}")
                print(f"局域网访问: http://{local_ip}:{new_port}")
                print(f"\n将局域网访问地址分享给其他人，他们就可以查看你的个人介绍网页了。")
                print(f"\n按 Ctrl+C 停止服务器。")
                httpd.serve_forever()
                break
        except Exception:
            continue
    else:
        print("无法启动服务器，请手动使用其他方法提供网页文件。")