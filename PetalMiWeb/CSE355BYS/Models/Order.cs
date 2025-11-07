using System;

public class Order
{
    public int OrderID { get; set; }
    public DateTime CreationDateTime { get; set; }
    public DateTime? AcceptanceDateTime { get; set; }
    public DateTime? ShippingDateTime { get; set; }
    public float? ShippingCost { get; set; }
    public float? TotalPrice { get; set; }
    public string OrderStatus { get; set; }
    public string PaymentStatus { get; set; }
    public string PackagingType { get; set; }
    public string IssueMessage { get; set; }
    public int CustomerID { get; set; }
    public int FloristID { get; set; }
    public int? DeliveryDriverID { get; set; }
} 