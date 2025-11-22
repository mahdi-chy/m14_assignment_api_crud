import 'package:flutter/material.dart';
import 'package:m14_assignment_api_crud/CRUD/model/product_model.dart';
import "package:m14_assignment_api_crud/CRUD/product_controller.dart";
import 'package:m14_assignment_api_crud/app.dart';

class Crud extends StatefulWidget {
  const Crud({super.key});

  @override
  State<Crud> createState() => _CrudState();
}

class _CrudState extends State<Crud> {
  ProductController productController = ProductController();

  @override
  void initState() {
    super.initState();
    fetchData();
  }

  Future fetchData() async {
    await productController.fetchProducts();
    if (mounted) setState(() {});
  }

  productDialog() {
    TextEditingController productNameController = TextEditingController();
    TextEditingController imgController = TextEditingController();
    TextEditingController qtyController = TextEditingController();
    TextEditingController unitPriceController = TextEditingController();
    TextEditingController totalPriceController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Add Product"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: productNameController,
              decoration: mmInputTextfieldStyle("Product Name"),
            ),
            SizedBox(height: 10),
            TextField(
              controller: imgController,
              decoration: mmInputTextfieldStyle("Product Image"),
            ),
            SizedBox(height: 10),
            TextField(
              controller: qtyController,
              decoration: mmInputTextfieldStyle("Product Quantity"),
            ),
            SizedBox(height: 10),
            TextField(
              controller: unitPriceController,
              decoration: mmInputTextfieldStyle("Product Unit Price"),
            ),
            SizedBox(height: 10),
            TextField(
              controller: totalPriceController,
              decoration: mmInputTextfieldStyle("Product Total Price"),
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text("Cancle"),
                ),
                TextButton(
                  onPressed: () async {
                    productController.createProduct(
                      Data(
                        productName: productNameController.text,
                        img: imgController.text,
                        qty: int.parse(qtyController.text),
                        unitPrice: int.parse(unitPriceController.text),
                        totalPrice: int.parse(totalPriceController.text),
                      ),
                    );
                    await fetchData();
                    Navigator.pop(context);
                  },
                  child: Text("Submit"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  InputDecoration mmInputTextfieldStyle(String labelText) {
    return InputDecoration(
      labelText: labelText,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(
          color: const Color.fromARGB(255, 27, 0, 148),
          width: 1,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4),
        borderSide: BorderSide(color: Colors.red, width: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: mmAppBarStyle("API CRUD (Project - M14)"),
      body: productController.isLoading
          ? Center(child: CircularProgressIndicator())
          : GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                childAspectRatio: 1,
              ),
              itemCount: productController.products.length,
              itemBuilder: (context, index) {
                final item = productController.products[index];
                return Card(
                  child: Column(
                    children: [
                      SizedBox(
                        height: 100,
                        child: Image.network(item.img.toString()),
                      ),
                      Text(
                        item.productName.toString(),
                        style: TextStyle(fontWeight: FontWeight.bold),
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        "Price:\$${item.unitPrice} | Quantity: ${item.qty}",
                        style: TextStyle(color: Colors.grey, fontSize: 12),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          IconButton(
                            onPressed: () {
                              productDialog();
                            },
                            icon: Icon(Icons.edit),
                            color: Colors.green,
                          ),
                          IconButton(
                            onPressed: () async {
                              await productController
                                  .deleteProduct(item.sId.toString())
                                  .then((value) {
                                    if (value) {
                                      fetchData();
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            "Product Deleted Successfully",
                                          ),
                                        ),
                                      );
                                    } else {
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        SnackBar(
                                          content: Text("Something went wrong"),
                                        ),
                                      );
                                    }
                                  });
                            },
                            icon: Icon(Icons.delete),
                            color: Colors.red,
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          productDialog();
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
