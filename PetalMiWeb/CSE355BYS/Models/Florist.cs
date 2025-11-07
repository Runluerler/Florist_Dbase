using System;

public class Florist
{
    public int FloristID { get; set; }
    public string Name { get; set; }
    public string Email { get; set; }
    public string WebsiteAddress { get; set; }
    public string Description { get; set; }
    public TimeSpan OpeningHour { get; set; }
    public TimeSpan ClosingHour { get; set; }
    public string PostalAddress { get; set; }
    public string PhoneNumber { get; set; }
    public float ShippingCost { get; set; }
    public float? AverageServiceTime { get; set; }
    public string Status { get; set; }
    public float? Rating { get; set; }
    public string Photo { get; set; }
} 