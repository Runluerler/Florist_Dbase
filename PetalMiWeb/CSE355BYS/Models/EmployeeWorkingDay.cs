using System;
public class EmployeeWorkingDay
{
    public int EmployeeWorkingDayID { get; set; }
    public TimeSpan EmployeeEntryHour { get; set; }
    public TimeSpan EmployeeExitHour { get; set; }
    public int? HoursWorked { get; set; }
    public int UserID { get; set; }
    public int WorkingDayID { get; set; }
} 