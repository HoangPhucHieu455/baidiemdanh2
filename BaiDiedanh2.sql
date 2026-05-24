order_list = ["GE001", "GE002", "GE003"]

while True:
    print("\n===== HỆ THỐNG QUẢN LÝ ĐƠN HÀNG GRAB EXPRESS =====")
    print("1. Hiển thị danh sách đơn hàng")
    print("2. Thêm đơn hàng mới")
    print("3. Xóa đơn hàng theo mã")
    print("4. Thoát chương trình")

    try:
        choice = int(input("Nhập lựa chọn của bạn (1-4): "))
    except ValueError:
        print("Lựa chọn không hợp lệ, vui lòng nhập lại!")
        continue

    if choice == 1:
        if order_list:
            print("\nDanh sách đơn hàng hiện tại:")
            for i, order in enumerate(order_list, start=1):
                print(f"{i}. {order}")
        else:
            print("Danh sách đơn hàng hiện đang trống.")

    elif choice == 2:
        code = input("Nhập mã đơn hàng mới: ").strip().upper()
        order_list.append(code)
        print(f"Đã thêm đơn hàng {code} thành công!")

    elif choice == 3:
        code = input("Nhập mã đơn hàng cần xóa: ").strip().upper()
        if code in order_list:
            order_list.remove(code)
            print(f"Đã xóa đơn hàng {code} thành công!")
        else:
            print("Không tìm thấy mã đơn hàng cần xóa!")

    elif choice == 4:
        print("Thoát chương trình.")
        break

    else:
        print("Lựa chọn không hợp lệ, vui lòng nhập lại!")
