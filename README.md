# VIA ProMax

Ứng dụng Windows giao diện neon/anime để ghép dữ liệu **VIA + Proxy theo từng dòng** và xuất file cấu hình.

> **Lưu ý bảo mật:** dữ liệu VIA có thể chứa mật khẩu, cookie và thông tin đăng nhập. Không commit các file dữ liệu VIA/Proxy thật lên GitHub và không chia sẻ chúng trong Issues, Pull Requests hoặc Releases.

## Tính năng

- Giao diện neon đỏ/xanh trên nền anime.
- Chọn file VIA `.txt`.
- Chọn file Proxy `.txt`.
- Kéo & thả file vào khu vực tương ứng (yêu cầu `tkinterdnd2`).
- Chọn loại proxy: Socks5, HTTP, v.v. theo tùy chọn trong giao diện.
- Ghép VIA và Proxy theo từng dòng.
- Kiểm tra số lượng VIA/Proxy phải khớp.
- Chọn thư mục lưu.
- Hiển thị ngày/thứ và đồng hồ thời gian thực.
- Background anime được **nhúng trực tiếp trong source**, nên không cần thư mục ảnh riêng khi chạy/build.

## Chạy từ source

Khuyến nghị Windows 10/11 và Python 3.10+.

```bat
python -m venv .venv
.venv\Scripts\activate
python -m pip install --upgrade pip
pip install -r requirements.txt
python Via_ProMax.py
```

Nếu PowerShell chặn activate:

```powershell
.\.venv\Scripts\Activate.ps1
```

## Build thành EXE

### Cách nhanh

Chạy:

```bat
build_exe.bat
```

File sẽ xuất hiện tại:

```text
dist\VIA-ProMax.exe
```

### Build thủ công

```bat
pip install -r requirements.txt
pyinstaller --clean --noconfirm Via_ProMax.spec
```

Bản build dùng `--windowed` nên khi chạy EXE sẽ không mở cửa sổ console.

## Cấu trúc project

```text
VIA-ProMax/
├── Via_ProMax.py
├── Via_ProMax.spec
├── requirements.txt
├── build_exe.bat
├── run_dev.bat
├── README.md
├── .gitignore
└── LICENSE
```

## Phát hành trên GitHub

Nên đưa **source code** vào repository và đưa file `.exe` vào **GitHub Releases**, thay vì commit EXE trực tiếp vào repository.

Quy trình:

1. Tạo repository mới trên GitHub.
2. Upload toàn bộ file trong thư mục project.
3. Commit và push.
4. Build `VIA-ProMax.exe` trên Windows.
5. Vào **Releases → New release**.
6. Chọn tag phiên bản, ví dụ `v1.0.0`.
7. Upload `VIA-ProMax.exe` vào phần Assets.
8. Publish release.

Người dùng cuối chỉ cần tải:

```text
VIA-ProMax.exe
```

từ phần **Releases → Assets**.

## Định dạng dữ liệu

### VIA

Source hiện tại đọc các dòng bắt đầu bằng số và có dấu `|`, với tối thiểu 7 trường.

Ví dụ cấu trúc:

```text
uid|password|fakey|email|pass2|...|cookie
```

Các dòng không hợp lệ sẽ được bỏ qua.

### Proxy

Mỗi proxy nằm trên một dòng. Source hiện tại xử lý các dòng có dạng phân tách bằng `:` và có ít nhất một chữ số trong phần đầu.

Ví dụ:

```text
127.0.0.1:1080
user:password@127.0.0.1:1080
```

Hãy kiểm tra định dạng proxy thực tế của bạn trước khi phát hành cho người khác.

## Bảo mật dữ liệu

Không đưa các file sau lên GitHub:

- File VIA thật.
- File Proxy thật.
- File output chứa cookie/mật khẩu.
- Log có chứa thông tin đăng nhập.
- File `.env` hoặc credential cá nhân.

`.gitignore` trong project đã chặn các tên file dữ liệu phổ biến, nhưng bạn vẫn nên kiểm tra `git status` trước khi push.

## Troubleshooting

### EXE báo Windows only

Source kiểm tra `ctypes.windll`, vì ứng dụng được thiết kế cho Windows.

### Kéo thả không hoạt động

Cài lại dependency:

```bat
pip install tkinterdnd2
```

### Build lỗi

Thử:

```bat
python -m pip install --upgrade pip
pip install -r requirements.txt
pyinstaller --clean --noconfirm Via_ProMax.spec
```

Nếu vẫn lỗi, chạy PyInstaller với console để xem traceback:

```bat
pyinstaller --clean --noconfirm --console Via_ProMax.spec
```

## License

Project này đi kèm file `LICENSE` mẫu MIT. Nếu bạn không muốn phát hành theo MIT, hãy thay file đó trước khi public repository.
