'''
=================================================
This is a simple shopping cart program that allows users to add, remove, and view items in their shopping cart.
Please note that some variables are written in Indonesian (e.g., nama, harga)
=================================================
'''
cart = {}
import time

def add_items ():
    '''
    This is the function used to add an item
    - If the price entered is not an integer, the user will be prompted to enter the correct numeric value
    '''
    nama = input('Insert item name: ')
    Test = True
    while Test == True:
        try:
            harga = int(input('Insert price (IDR): '))
            Test = False
        except:
            print("Please input numbers (INT)")
    cart.update({nama : harga})
    print(f'Item {nama} successfully added to the cart.')
    print(cart)
    

def del_item ():
    '''
    This is the function used to remove an item from the cart
    - If the name entered is not in the list, no item will be removed
    - The item name is a string, so it is case-sensitive
    '''
    del_name = input ('Enter the name of the item you want to remove: ')
    if del_name in cart:
        cart.pop(del_name)
        print(f'Item {del_name} successfully deleted from the cart.')
    else:
        print ('Item is not in the list')

def show_items ():
    '''
    This is the function used to display the items in the cart
    - If the list is empty, a message will be shown prompting the user to add items
    '''
    no = 0
    if not cart:
        print ('The cart is still empty. Please add items.')
    else:
        for nama, harga in cart.items():
            print(f'{no}. {nama} - Rp {harga}.00') # price is in IDR (Indonesian Rupiah)
            no += 1

def total_items ():
    '''
    This is the function used to calculate the total cost of the items in the cart
    - If the list is empty, a message will be displayed prompting the user to add items
    '''
    if not cart: 
        print ('The cart is empty. Please add items.')
    else:
        jumlah = sum(cart.values())
        print (f'Total cost: Rp {jumlah}.00')


def main():
    while True:
        print('''
Menu:
1. Add item(s)
2. Remove item(s)
3. Show items in cart
4. Total cost
5. Exit
''')
        pilihan = input('Option :')
        
        if pilihan == '1':
           add_items()
        elif pilihan == '2':
            del_item()
        elif pilihan == '3':
            show_items ()
            time.sleep(2)
        elif pilihan == '4':
            total_items ()
            time.sleep(2)
        elif pilihan == '5':
            print('See you again! Thank you for shopping at Happy Shop')
            break
        else:
            print('Invalid choice. Please try again.')
            


if __name__ == '__main__':
    print('Welcome to Happy Shop')
    main()

