3-bit 4-to-1 Multiplexer (MUX4to1) – Quartus Project

📌 Giới thiệu

Dự án này hiện thực bộ chọn 4 ngõ vào (4-to-1 multiplexer) dành cho bus 3-bit, được thiết kế trên Intel Quartus Prime.
Mạch cho phép chọn một trong bốn bus 3-bit đầu vào: A, B, C, D, thông qua hai tín hiệu chọn S1, S0.

🎯 Chức năng
Đầu vào

A[2:0] — đầu vào 3-bit thứ nhất

B[2:0] — đầu vào 3-bit thứ hai

C[2:0] — đầu vào 3-bit thứ ba

D[2:0] — đầu vào 3-bit thứ tư

S1, S0 — 2 bit chọn (Select)

Đầu ra

M[2:0] — bus 3-bit đã được chọn

Bảng chọn (Truth Table)
| S1 | S0 | Đầu ra |
| -- | -- | ------ |
| 0  | 0  | M = A  |
| 0  | 1  | M = B  |
| 1  | 0  | M = C  |
| 1  | 1  | M = D  |

Mạch hoạt động chính xác như MUX4to1 tiêu chuẩn nhưng áp dụng song song trên 3 bit.

📐 Thiết kế mạch

Thiết kế gồm:

3 MUX 4:1, mỗi MUX xử lý 1 bit: bit 2, bit 1 và bit 0

Tất cả dùng chung hai tín hiệu chọn S1, S0

Bus tap để tách các bit từ A, B, C, D và đưa vào các MUX tương ứng

Sơ đồ tổng quát
A[2] ┐
B[2] ┤
C[2] ┤→ MUX4 → M[2]
D[2] ┘

A[1] ┐
B[1] ┤
C[1] ┤→ MUX4 → M[1]
D[1] ┘

A[0] ┐
B[0] ┤
C[0] ┤→ MUX4 → M[0]
D[0] ┘
           ↑
        S1, S0 dùng chung


🧪 Mô phỏng

Dự án có kèm waveform mô phỏng để xác nhận:

Thay đổi S1, S0 (00 → 01 → 10 → 11)

Giá trị A, B, C, D thay đổi theo nhiều mẫu

Đầu ra M luôn khớp với bus được chọn

📷 Hình ảnh / Screenshot

![Schematic](./images/Schematic.png)
![Waveform](./images/Waveform.png)

🚀 Kết luận

Dự án thể hiện:

Kỹ thuật nhân bản phần tử logic để xử lý bus nhiều bit

Cách sử dụng bus tap đúng trong Quartus

Xây dựng mạch tổ hợp từ các block đơn giản

Kiểm chứng bằng mô phỏng waveform

Mạch hoạt động chính xác và phù hợp cho bài tập hoặc demo.