import ballerina/constraint;

type UserInsert record {|
    string name;
    string email;
    string contactNumber;
    string password;
|};

public type User record {|
    readonly string id; 
    *UserInsert;          
|};

type LoginRequest record {|
    string email;
    string password;
|};

public type RoomInsert record {|  
    string ownerId;
    string name;         
    string[] roommateIds;   
|};

public type Room record {|
    readonly string id;
    string roomCode;   
    *RoomInsert;     
|};

public type RoommateInsert record {|
    @constraint:String {minLength: 2}   
    string roomCode; 
    int[] busyDays;
    string[] dislikedChores?;
|};

public type Roommate record {
    readonly string userId;
    *UserInsert;
    *RoommateInsert;
};

type RoommateRequest record {|
    User user;
    RoommateInsert roommate;
|};

public type TaskInsert record {|
   @constraint:String {minLength: 3}
    string title;    
    string description;
    string category;
    string roomCode = "";
    string priority = "medium";
    string frequency = "weekly";
    int day = 1;
|};

public type Task record {
    readonly string id;
    *TaskInsert; 
    string? assignedTo = ();
    string status = "pending";
    string dueDate = "";
    string createdAt = "";
};

public enum TaskStatus {
    PENDING = "Pending",
    COMPLETED = "Completed",
    NEGLECTED = "Neglected"
};

public type Assignment record {
    readonly string id;
    string taskId;
    string roomCode = "";
    string assigneeId;
    string assigneeName = "";
    string taskTitle = "";
    string taskCategory = "";
    string assignedDate;    
    string dueDate = "";
    TaskStatus status = PENDING;
};

public type RotaTaskInsert record {|      
    string taskId;
    string roomCode = "";
    string startDate; // yyyy-mm-dd   
    string frequency; // daily,weekly,monthly
    int day; // how often to rotate for weekly day of week, for monthly day of month  , 0 for sunday
    Assignment[] history = [];
|};

public type RotaTask record {|
    readonly string id;
    *RotaTaskInsert;
    string[] roommateIds;
    int currentIndex = 0;
    string currentAssignee;
|};

type ExpenseInsert record {|
    string title;
    string description;
    string payer;
    decimal amount;
    string[] participants; // All people responsible
    string addedDate; 
|};

public type Expense record {
    readonly string id;
    *ExpenseInsert;
    map<decimal>owes;
    string status;   
};

// Routine & Scheduling DTOs
public type ScheduleRequest record {|
    string roomCode;
    int daysToSchedule = 14;
    string algorithm = "dynamic_rotation";
|};

public type AutoAssignRequest record {|
    string roomCode;
|};

public type AssignmentStatusUpdate record {|
    TaskStatus status;
|};

public type RoommateWorkload record {|
    string userId;
    string name;
    int pendingCount;
    int completedCount;
    int neglectedCount;
    int totalCount;
|};

public type ScheduleSummary record {|
    string roomCode;
    int totalTasks;
    int totalAssignments;
    RoommateWorkload[] roommateWorkloads;
    string lastRotatedAt;
|};

// ==========================================
// CHORE SWAP & TRADE DTOs
// ==========================================
public enum SwapStatus {
    SWAP_PENDING = "Pending",
    SWAP_ACCEPTED = "Accepted",
    SWAP_REJECTED = "Rejected",
    SWAP_CANCELLED = "Cancelled"
};

public type SwapRequest record {|
    readonly string id;
    string roomCode;
    string fromUserId;
    string fromUserName;
    string toUserId;
    string toUserName;
    string fromAssignmentId;
    string taskTitle;
    string assignedDate;
    string? toAssignmentId = ();
    string reason = "";
    SwapStatus status = SWAP_PENDING;
    string createdAt;
|};

public type CreateSwapRequest record {|
    string roomCode;
    string fromUserId;
    string toUserId;
    string fromAssignmentId;
    string? toAssignmentId = ();
    string reason = "";
|};

// ==========================================
// NOTIFICATIONS DTOs
// ==========================================
public type Notification record {|
    readonly string id;
    string userId;
    string roomCode;
    string title;
    string message;
    string taskTitle;
    string dueDate;
    string createdAt;
    boolean isRead = false;
|};

// ==========================================
// GAMIFICATION & KARMA DTOs
// ==========================================
public type LeaderboardEntry record {|
    string userId;
    string name;
    int karmaScore;
    int completedTasks;
    int neglectedTasks;
    int pendingTasks;
    decimal completionRate;
    string badge;
|};
