using System;

public class Product
{
    public int ProductID { get; set; }
    public string Name { get; set; }
    public string Description { get; set; }
    public float PurchasePrice { get; set; }
    public float SalePrice { get; set; }
    public int? TotalUnitsAvailable { get; set; }
    public int? SoldUnits { get; set; }
    public string Category { get; set; }
    public int? Priority { get; set; }
    public string Photo { get; set; }
    public int FloristID { get; set; }
    public int SupplierID { get; set; }
} 