# 学习通自动化脚本

## 运行

需要 Python 3。首次运行 `run.sh` 时会创建 `.venv` 虚拟环境；每次启动都会检查并安装 `requirements.txt` 中缺少的依赖。

```bash
cp config_template.ini config.ini
# 编辑 config.ini，填写账号、密码和可选课程 ID
chmod +x run.sh
./run.sh -c config.ini
```

也可以直接传入命令行参数：

```bash
./run.sh -u "手机号" -p "密码" -l "课程ID列表" -s 1
```

`-l` 可省略以交互方式选择课程；账号和密码也可在启动后输入。请勿将包含真实账号密码的 `config.ini` 提交到版本库。
