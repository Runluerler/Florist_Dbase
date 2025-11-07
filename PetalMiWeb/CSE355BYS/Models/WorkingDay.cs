using System;

public class WorkingDay
{
    public int WorkingDayID { get; set; }
    public TimeSpan FloristEntryHour { get; set; }
    public TimeSpan FloristExitHour { get; set; }
    public string DayOfTheWeek { get; set; }
    public int FloristID { get; set; }
} 