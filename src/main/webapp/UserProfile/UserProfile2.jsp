<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="entities.User" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Carvila - User Profile</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        /* Notification Alert Animation */
        @keyframes progress {
            from { width: 100%; }
            to { width: 0%; }
        }
        
        #progressBar {
            animation: progress 5s linear forwards;
        }
        .profile-pic-upload {
            position: relative;
            width: 120px;
            height: 120px;
            margin: 0 auto;
        }
        .profile-pic-upload img {
            width: 120px;
            height: 120px;
            object-fit: cover;
            border-radius: 50%;
            border: 3px solid #3b82f6;
        }
        .profile-pic-upload .upload-btn {
            position: absolute;
            bottom: 0;
            right: 0;
            background: #3b82f6;
            color: white;
            border-radius: 50%;
            width: 36px;
            height: 36px;
            display: flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
        }
        .profile-pic-upload input[type="file"] {
            display: none;
        }
        .tab-content {
            display: none;
        }
        .tab-content.active {
            display: block;
            animation: fadeIn 0.5s;
        }
        @keyframes fadeIn {
            from { opacity: 0; }
            to { opacity: 1; }
        }
        .booking-card {
            transition: all 0.3s ease;
        }
        .booking-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.1);
        }
        .status-badge {
            padding: 4px 8px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
        }
        .status-completed {
            background-color: #d1fae5;
            color: #065f46;
        }
        .status-upcoming {
            background-color: #bfdbfe;
            color: #1e40af;
        }
        .status-cancelled {
            background-color: #fee2e2;
            color: #991b1b;
        }
    </style>
</head>
<%
User user = null;
String user_name = "Admin";
String user_email = "Admin@gmail.com";

if(session.getAttribute("user") != null)
{
	user = (User)session.getAttribute("user");
	user_name = user.getUserName();
	user_email = user.getEmail();
}else{
	
}
%>
<body class="bg-gray-100 font-sans">
    <!-- Notification Alert -->
    <div id="notificationAlert" class="hidden fixed top-4 right-4 w-80 bg-white rounded-lg shadow-lg z-50 overflow-hidden">
        <div class="p-4">
            <div class="flex justify-between items-start">
                <div class="flex items-start space-x-2">
                    <div class="bg-blue-100 p-2 rounded-full">
                        <i class="fas fa-bell text-blue-600"></i>
                    </div>
                    <div>
                        <p class="font-medium">New Notification</p>
                        <p id="alertMessage" class="text-sm text-gray-600"></p>
                    </div>
                </div>
                <button id="closeAlertBtn" class="text-gray-400 hover:text-gray-600">
                    <i class="fas fa-times"></i>
                </button>
            </div>
        </div>
        <div id="progressBar" class="h-1 bg-blue-600 w-full"></div>
    </div>

    <div class="min-h-screen">
        <!-- Header -->
        <header class="bg-blue-600 text-white shadow-md">
            <div class="container mx-auto px-4 py-4 flex justify-between items-center">
                <div class="flex items-center space-x-2">
                    <i class="fas fa-car text-2xl"></i>
                    <h1 class="text-2xl font-bold">Carvila</h1>
                </div>
                <div class="flex items-center space-x-4">
                    <button class="bg-blue-700 hover:bg-blue-800 px-4 py-2 rounded-lg flex items-center">
                        <i class="fas fa-home mr-2"></i> Home
                    </button>
                    <div class="relative">
                        <button id="notificationBtn" class="relative p-2 rounded-full hover:bg-blue-700">
                            <i class="fas fa-bell"></i>
                            <span class="absolute top-0 right-0 h-2 w-2 rounded-full bg-red-500"></span>
                        </button>
                        <div id="notificationDropdown" class="hidden absolute right-0 mt-2 w-80 bg-white rounded-md shadow-lg z-50 border border-gray-200">
                            <div class="p-3 border-b border-gray-200 flex justify-between items-center">
                                <h3 class="font-bold">Notifications</h3>
                                <button class="text-blue-600 text-sm hover:underline">Mark all as read</button>
                            </div>
                            <div class="max-h-96 overflow-y-auto">
                                <!-- Notification Item 1 -->
                                <div class="p-3 border-b border-gray-200 hover:bg-gray-50">
                                    <div class="flex justify-between">
                                        <div class="flex items-start space-x-2">
                                            <div class="bg-blue-100 p-2 rounded-full">
                                                <i class="fas fa-car text-blue-600"></i>
                                            </div>
                                            <div>
                                                <p class="font-medium">Booking Confirmed</p>
                                                <p class="text-sm text-gray-600">Your Tesla Model 3 booking is confirmed</p>
                                                <p class="text-xs text-gray-500 mt-1">2 hours ago</p>
                                            </div>
                                        </div>
                                        <button class="text-gray-400 hover:text-red-500 delete-notification" data-notification-id="1">
                                            <i class="fas fa-times"></i>
                                        </button>
                                    </div>
                                </div>
                                <!-- Notification Item 2 -->
                                <div class="p-3 border-b border-gray-200 hover:bg-gray-50 bg-blue-50">
                                    <div class="flex justify-between">
                                        <div class="flex items-start space-x-2">
                                            <div class="bg-green-100 p-2 rounded-full">
                                                <i class="fas fa-check-circle text-green-600"></i>
                                            </div>
                                            <div>
                                                <p class="font-medium">Payment Received</p>
                                                <p class="text-sm text-gray-600">Your refund of $89.00 has been processed</p>
                                                <p class="text-xs text-gray-500 mt-1">1 day ago</p>
                                            </div>
                                        </div>
                                        <button class="text-gray-400 hover:text-red-500 delete-notification" data-notification-id="2">
                                            <i class="fas fa-times"></i>
                                        </button>
                                    </div>
                                </div>
                                <!-- Notification Item 3 -->
                                <div class="p-3 border-b border-gray-200 hover:bg-gray-50">
                                    <div class="flex justify-between">
                                        <div class="flex items-start space-x-2">
                                            <div class="bg-yellow-100 p-2 rounded-full">
                                                <i class="fas fa-exclamation-triangle text-yellow-600"></i>
                                            </div>
                                            <div>
                                                <p class="font-medium">Reminder</p>
                                                <p class="text-sm text-gray-600">Your booking starts tomorrow at 10 AM</p>
                                                <p class="text-xs text-gray-500 mt-1">2 days ago</p>
                                            </div>
                                        </div>
                                        <button class="text-gray-400 hover:text-red-500 delete-notification" data-notification-id="3">
                                            <i class="fas fa-times"></i>
                                        </button>
                                    </div>
                                </div>
                            </div>
                            <div class="p-3 text-center">
                                <a href="#" class="text-blue-600 text-sm hover:underline">View all notifications</a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </header>

        <!-- Main Content -->
        <main class="container mx-auto px-4 py-8">
            <div class="flex flex-col lg:flex-row gap-8">
                <!-- Sidebar -->
                <aside class="w-full lg:w-1/4">
                    <div class="bg-white rounded-xl shadow-md overflow-hidden">
                        <!-- Profile Card -->
                        <div class="p-6 text-center">
                            <div class="profile-pic-upload mb-4">
                                <img id="profileImage" src="https://randomuser.me/api/portraits/men/32.jpg" alt="Profile Picture">
                                <label for="uploadProfilePic" class="upload-btn">
                                    <i class="fas fa-camera"></i>
                                </label>
                                <input type="file" id="uploadProfilePic" accept="image/*">
                            </div>
                            <h2 class="text-xl font-bold"><%= user_name %></h2>
                            <p class="text-gray-600 mb-2"><%= user_email %></p>
                            <div class="flex justify-center space-x-2 mb-4">
                                <i class="fas fa-star text-yellow-400"></i>
                                <i class="fas fa-star text-yellow-400"></i>
                                <i class="fas fa-star text-yellow-400"></i>
                                <i class="fas fa-star text-yellow-400"></i>
                                <i class="fas fa-star-half-alt text-yellow-400"></i>
                            </div>
                            <button id="editProfileBtn" class="bg-blue-600 hover:bg-blue-700 text-white px-4 py-2 rounded-lg w-full mb-4">
                                <i class="fas fa-edit mr-2"></i> Edit Profile
                            </button>
                        </div>

                        <!-- Navigation -->
                        <nav class="border-t border-gray-200">
                            <ul>
                                <li>
                                    <button data-tab="overview" class="tab-btn w-full text-left px-6 py-3 hover:bg-gray-100 flex items-center text-blue-600 border-l-4 border-blue-600">
                                        <i class="fas fa-user mr-3"></i> Profile Overview
                                    </button>
                                </li>
                                <li>
                                    <button data-tab="bookings" class="tab-btn w-full text-left px-6 py-3 hover:bg-gray-100 flex items-center text-gray-700">
                                        <i class="fas fa-calendar-alt mr-3"></i> Booking History
                                    </button>
                                </li>
                                <li>
                                    <button data-tab="security" class="tab-btn w-full text-left px-6 py-3 hover:bg-gray-100 flex items-center text-gray-700">
                                        <i class="fas fa-shield-alt mr-3"></i> Security Settings
                                    </button>
                                </li>
                                <li>
                                    <button data-tab="address" class="tab-btn w-full text-left px-6 py-3 hover:bg-gray-100 flex items-center text-gray-700">
                                        <i class="fas fa-map-marker-alt mr-3"></i> Address Management
                                    </button>
                                </li>
                                <li>
                                    <button data-tab="social" class="tab-btn w-full text-left px-6 py-3 hover:bg-gray-100 flex items-center text-gray-700">
                                        <i class="fas fa-share-alt mr-3"></i> Social Media
                                    </button>
                                </li>
                                <li>
                                    <button class="w-full text-left px-6 py-3 hover:bg-gray-100 flex items-center text-red-600">
                                        <i class="fas fa-sign-out-alt mr-3"></i> Logout
                                    </button>
                                </li>
                            </ul>
                        </nav>
                    </div>
                </aside>

                <!-- Main Content Area -->
                <div class="w-full lg:w-3/4">
                    <!-- Overview Tab -->
                    <div id="overview" class="tab-content active">
                        <div class="bg-white rounded-xl shadow-md p-6 mb-6">
                            <h2 class="text-xl font-bold mb-4 flex items-center">
                                <i class="fas fa-user-circle mr-2 text-blue-600"></i> Personal Information
                            </h2>
                            <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                                <div>
                                    <label class="block text-gray-700 mb-1">Full Name</label>
                                    <p class="font-medium"><%= user_name %></p>
                                </div>
                                <div>
                                    <label class="block text-gray-700 mb-1">Email Address</label>
                                    <p class="font-medium"><%= user_email %></p>
                                </div>
                                <div>
                                    <label class="block text-gray-700 mb-1">Phone Number</label>
                                    <p class="font-medium">+1 (555) 123-4567</p>
                                </div>
                                <div>
                                    <label class="block text-gray-700 mb-1">Date of Birth</label>
                                    <p class="font-medium">January 15, 1985</p>
                                </div>
                                <div>
                                    <label class="block text-gray-700 mb-1">Member Since</label>
                                    <p class="font-medium">June 2020</p>
                                </div>
                                <div>
                                    <label class="block text-gray-700 mb-1">Loyalty Points</label>
                                    <p class="font-medium">1,250 points</p>
                                </div>
                            </div>
                        </div>

                        <div class="bg-white rounded-xl shadow-md p-6">
                            <h2 class="text-xl font-bold mb-4 flex items-center">
                                <i class="fas fa-id-card mr-2 text-blue-600"></i> Driver's License Information
                            </h2>
                            <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                                <div>
                                    <label class="block text-gray-700 mb-1">License Number</label>
                                    <p class="font-medium">DL123456789</p>
                                </div>
                                <div>
                                    <label class="block text-gray-700 mb-1">Expiration Date</label>
                                    <p class="font-medium">December 31, 2025</p>
                                </div>
                                <div>
                                    <label class="block text-gray-700 mb-1">Issuing State</label>
                                    <p class="font-medium">California</p>
                                </div>
                                <div>
                                    <label class="block text-gray-700 mb-1">Verified Status</label>
                                    <p class="font-medium text-green-600 flex items-center">
                                        <i class="fas fa-check-circle mr-1"></i> Verified
                                    </p>
                                </div>
                            </div>
                            <div class="mt-6">
                                <button class="bg-blue-600 hover:bg-blue-700 text-white px-4 py-2 rounded-lg">
                                    <i class="fas fa-upload mr-2"></i> Upload New License
                                </button>
                            </div>
                        </div>
                    </div>

                    <!-- Bookings Tab -->
                    <div id="bookings" class="tab-content">
                        <div class="bg-white rounded-xl shadow-md p-6">
                            <h2 class="text-xl font-bold mb-6 flex items-center">
                                <i class="fas fa-calendar-alt mr-2 text-blue-600"></i> Your Bookings
                            </h2>
                            
                            <div class="flex mb-4">
                                <button class="px-4 py-2 bg-blue-600 text-white rounded-l-lg">All</button>
                                <button class="px-4 py-2 bg-gray-200 hover:bg-gray-300">Upcoming</button>
                                <button class="px-4 py-2 bg-gray-200 hover:bg-gray-300">Completed</button>
                                <button class="px-4 py-2 bg-gray-200 hover:bg-gray-300 rounded-r-lg">Cancelled</button>
                            </div>
                            
                            <div class="space-y-4">
                                <!-- Booking Card 1 -->
                                <div class="booking-card bg-white border border-gray-200 rounded-lg p-4 hover:border-blue-500">
                                    <div class="flex flex-col md:flex-row md:items-center md:justify-between">
                                        <div class="flex items-center mb-4 md:mb-0">
                                            <img src="https://cdn.jdpower.com/Models/640x480/2022-Tesla-Model3.jpg" alt="Tesla Model 3" class="w-20 h-20 object-cover rounded-lg mr-4">
                                            <div>
                                                <h3 class="font-bold">Tesla Model 3</h3>
                                                <p class="text-gray-600 text-sm">Booking #CARV-2023-001</p>
                                            </div>
                                        </div>
                                        <div class="flex flex-col md:items-end">
                                            <span class="status-badge status-completed mb-2">Completed</span>
                                            <p class="font-bold text-lg">$89.00</p>
                                            <p class="text-gray-600 text-sm">Jun 12-15, 2023</p>
                                        </div>
                                    </div>
                                    <div class="mt-4 pt-4 border-t border-gray-200 flex justify-between">
                                        <button class="text-blue-600 hover:text-blue-800 flex items-center book-again-btn" data-car="Tesla Model 3">
                                            <i class="fas fa-redo mr-1"></i> Book Again
                                        </button>
                                        <button class="text-gray-600 hover:text-gray-800 flex items-center view-invoice-btn" data-booking-id="CARV-2023-001">
                                            <i class="fas fa-file-invoice mr-1"></i> View Invoice
                                        </button>
                                        <button class="text-gray-600 hover:text-gray-800 flex items-center rate-experience-btn" data-booking-id="CARV-2023-001">
                                            <i class="fas fa-star mr-1"></i> Rate Experience
                                        </button>
                                    </div>
                                </div>
                                
                                <!-- Booking Card 2 -->
                                <div class="booking-card bg-white border border-gray-200 rounded-lg p-4 hover:border-blue-500">
                                    <div class="flex flex-col md:flex-row md:items-center md:justify-between">
                                        <div class="flex items-center mb-4 md:mb-0">
                                            <img src="https://cdn.jdpower.com/Models/640x480/2022-Toyota-Camry.jpg" alt="Toyota Camry" class="w-20 h-20 object-cover rounded-lg mr-4">
                                            <div>
                                                <h3 class="font-bold">Toyota Camry</h3>
                                                <p class="text-gray-600 text-sm">Booking #CARV-2023-002</p>
                                            </div>
                                        </div>
                                        <div class="flex flex-col md:items-end">
                                            <span class="status-badge status-upcoming mb-2">Upcoming</span>
                                            <p class="font-bold text-lg">$65.00/day</p>
                                            <p class="text-gray-600 text-sm">Aug 5-10, 2023</p>
                                        </div>
                                    </div>
                                    <div class="mt-4 pt-4 border-t border-gray-200 flex justify-between">
                                        <button class="text-blue-600 hover:text-blue-800 flex items-center modify-booking-btn" data-booking-id="CARV-2023-002">
                                            <i class="fas fa-edit mr-1"></i> Modify Booking
                                        </button>
                                        <button class="text-red-600 hover:text-red-800 flex items-center cancel-booking-btn" data-booking-id="CARV-2023-002">
                                            <i class="fas fa-times mr-1"></i> Cancel Booking
                                        </button>
                                    </div>
                                </div>
                                
                                <!-- Booking Card 3 -->
                                <div class="booking-card bg-white border border-gray-200 rounded-lg p-4 hover:border-blue-500">
                                    <div class="flex flex-col md:flex-row md:items-center md:justify-between">
                                        <div class="flex items-center mb-4 md:mb-0">
                                            <img src="https://cdn.jdpower.com/Models/640x480/2022-Ford-Mustang.jpg" alt="Ford Mustang" class="w-20 h-20 object-cover rounded-lg mr-4">
                                            <div>
                                                <h3 class="font-bold">Ford Mustang GT</h3>
                                                <p class="text-gray-600 text-sm">Booking #CARV-2023-003</p>
                                            </div>
                                        </div>
                                        <div class="flex flex-col md:items-end">
                                            <span class="status-badge status-cancelled mb-2">Cancelled</span>
                                            <p class="font-bold text-lg">$99.00/day</p>
                                            <p class="text-gray-600 text-sm">Jul 1-3, 2023</p>
                                        </div>
                                    </div>
                                    <div class="mt-4 pt-4 border-t border-gray-200 flex justify-between">
                                        <button class="text-blue-600 hover:text-blue-800 flex items-center book-again-btn" data-car="Ford Mustang GT">
                                            <i class="fas fa-redo mr-1"></i> Book Again
                                        </button>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Security Tab -->
                    <div id="security" class="tab-content">
                        <div class="bg-white rounded-xl shadow-md p-6">
                            <h2 class="text-xl font-bold mb-6 flex items-center">
                                <i class="fas fa-shield-alt mr-2 text-blue-600"></i> Security Settings
                            </h2>
                            
                            <div class="space-y-6">
                                <!-- Password Change -->
                                <div class="border border-gray-200 rounded-lg p-4">
                                    <h3 class="font-bold mb-3 flex items-center">
                                        <i class="fas fa-key mr-2 text-blue-600"></i> Change Password
                                    </h3>
                                    <div class="space-y-4">
                                        <div>
                                            <label class="block text-gray-700 mb-1">Current Password</label>
                                            <input type="password" class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500">
                                        </div>
                                        <div>
                                            <label class="block text-gray-700 mb-1">New Password</label>
                                            <input type="password" class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500">
                                        </div>
                                        <div>
                                            <label class="block text-gray-700 mb-1">Confirm New Password</label>
                                            <input type="password" class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500">
                                        </div>
                                        <button class="bg-blue-600 hover:bg-blue-700 text-white px-4 py-2 rounded-lg">
                                            Update Password
                                        </button>
                                    </div>
                                </div>
                                
                                <!-- Two-Factor Authentication -->
                                <div class="border border-gray-200 rounded-lg p-4">
                                    <div class="flex justify-between items-center">
                                        <div>
                                            <h3 class="font-bold mb-1 flex items-center">
                                                <i class="fas fa-mobile-alt mr-2 text-blue-600"></i> Two-Factor Authentication
                                            </h3>
                                            <p class="text-gray-600 text-sm">Add an extra layer of security to your account</p>
                                        </div>
                                        <label class="relative inline-flex items-center cursor-pointer">
                                            <input type="checkbox" value="" class="sr-only peer" checked>
                                            <div class="w-11 h-6 bg-gray-200 peer-focus:outline-none peer-focus:ring-4 peer-focus:ring-blue-300 rounded-full peer peer-checked:after:translate-x-full peer-checked:after:border-white after:content-[''] after:absolute after:top-[2px] after:left-[2px] after:bg-white after:border-gray-300 after:border after:rounded-full after:h-5 after:w-5 after:transition-all peer-checked:bg-blue-600"></div>
                                        </label>
                                    </div>
                                    <div class="mt-4 pt-4 border-t border-gray-200">
                                        <p class="text-green-600 flex items-center">
                                            <i class="fas fa-check-circle mr-2"></i> Two-factor authentication is currently enabled
                                        </p>
                                        <p class="text-sm text-gray-600 mt-2">You'll be asked for a verification code when signing in from a new device.</p>
                                    </div>
                                </div>
                                
                                <!-- Login Activity -->
                                <div class="border border-gray-200 rounded-lg p-4">
                                    <h3 class="font-bold mb-3 flex items-center">
                                        <i class="fas fa-history mr-2 text-blue-600"></i> Recent Login Activity
                                    </h3>
                                    <div class="space-y-3">
                                        <div class="flex justify-between items-center p-2 hover:bg-gray-50 rounded">
                                            <div>
                                                <p class="font-medium">San Francisco, CA</p>
                                                <p class="text-sm text-gray-600">Chrome on Windows • Jul 15, 2023 10:30 AM</p>
                                            </div>
                                            <span class="text-green-600 text-sm">Current session</span>
                                        </div>
                                        <div class="flex justify-between items-center p-2 hover:bg-gray-50 rounded">
                                            <div>
                                                <p class="font-medium">New York, NY</p>
                                                <p class="text-sm text-gray-600">Safari on iPhone • Jul 14, 2023 8:45 PM</p>
                                            </div>
                                            <button class="text-red-600 text-sm hover:underline">Log out device</button>
                                        </div>
                                        <div class="flex justify-between items-center p-2 hover:bg-gray-50 rounded">
                                            <div>
                                                <p class="font-medium">Chicago, IL</p>
                                                <p class="text-sm text-gray-600">Firefox on Mac • Jul 10, 2023 3:20 PM</p>
                                            </div>
                                            <button class="text-red-600 text-sm hover:underline">Log out device</button>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Address Tab -->
                    <div id="address" class="tab-content">
                        <div class="bg-white rounded-xl shadow-md p-6">
                            <h2 class="text-xl font-bold mb-6 flex items-center">
                                <i class="fas fa-map-marker-alt mr-2 text-blue-600"></i> Address Management
                            </h2>
                            
                            <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                                <!-- Address items will be dynamically inserted here -->
                                <div id="addressList"></div>
                                
                                <!-- Add New Address -->
                                <div id="addAddressBtn" class="border-2 border-dashed border-gray-300 rounded-lg p-4 flex items-center justify-center min-h-[200px] hover:bg-gray-50 cursor-pointer">
                                    <div class="text-center">
                                        <i class="fas fa-plus-circle text-3xl text-blue-600 mb-2"></i>
                                        <p class="font-medium text-blue-600">Add New Address</p>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Social Tab -->
                    <div id="social" class="tab-content">
                        <div class="bg-white rounded-xl shadow-md p-6">
                            <h2 class="text-xl font-bold mb-6 flex items-center">
                                <i class="fas fa-share-alt mr-2 text-blue-600"></i> Social Media Connections
                            </h2>
                            
                            <div class="space-y-6">
                                <!-- Social Accounts -->
                                <div class="border border-gray-200 rounded-lg p-4">
                                    <h3 class="font-bold mb-4">Connected Accounts</h3>
                                    <div class="space-y-4">
                                        <!-- Google -->
                                        <div class="flex justify-between items-center p-3 bg-gray-50 rounded-lg">
                                            <div class="flex items-center">
                                                <div class="w-10 h-10 rounded-full bg-red-100 flex items-center justify-center mr-3">
                                                    <i class="fab fa-google text-red-600"></i>
                                                </div>
                                                <div>
                                                    <p class="font-medium">Google</p>
                                                    <p class="text-sm text-gray-600">john.doe@gmail.com</p>
                                                </div>
                                            </div>
                                            <button class="text-red-600 hover:text-red-800">
                                                <i class="fas fa-unlink"></i> Disconnect
                                            </button>
                                        </div>
                                        
                                        <!-- Facebook -->
                                        <div class="flex justify-between items-center p-3 bg-gray-50 rounded-lg">
                                            <div class="flex items-center">
                                                <div class="w-10 h-10 rounded-full bg-blue-100 flex items-center justify-center mr-3">
                                                    <i class="fab fa-facebook-f text-blue-600"></i>
                                                </div>
                                                <div>
                                                    <p class="font-medium">Facebook</p>
                                                    <p class="text-sm text-gray-600">Connected</p>
                                                </div>
                                            </div>
                                            <button class="text-red-600 hover:text-red-800">
                                                <i class="fas fa-unlink"></i> Disconnect
                                            </button>
                                        </div>
                                    </div>
                                </div>
                                
                                <!-- Connect More Accounts -->
                                <div class="border border-gray-200 rounded-lg p-4">
                                    <h3 class="font-bold mb-4">Connect More Accounts</h3>
                                    <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
                                        <!-- Twitter -->
                                        <button class="flex items-center p-3 border border-gray-200 rounded-lg hover:bg-gray-50">
                                            <div class="w-10 h-10 rounded-full bg-blue-100 flex items-center justify-center mr-3">
                                                <i class="fab fa-twitter text-blue-400"></i>
                                            </div>
                                            <span>Connect Twitter</span>
                                        </button>
                                        
                                        <!-- LinkedIn -->
                                        <button class="flex items-center p-3 border border-gray-200 rounded-lg hover:bg-gray-50">
                                            <div class="w-10 h-10 rounded-full bg-blue-100 flex items-center justify-center mr-3">
                                                <i class="fab fa-linkedin-in text-blue-700"></i>
                                            </div>
                                            <span>Connect LinkedIn</span>
                                        </button>
                                        
                                        <!-- Instagram -->
                                        <button class="flex items-center p-3 border border-gray-200 rounded-lg hover:bg-gray-50">
                                            <div class="w-10 h-10 rounded-full bg-pink-100 flex items-center justify-center mr-3">
                                                <i class="fab fa-instagram text-pink-600"></i>
                                            </div>
                                            <span>Connect Instagram</span>
                                        </button>
                                        
                                        <!-- Apple -->
                                        <button class="flex items-center p-3 border border-gray-200 rounded-lg hover:bg-gray-50">
                                            <div class="w-10 h-10 rounded-full bg-gray-100 flex items-center justify-center mr-3">
                                                <i class="fab fa-apple text-gray-800"></i>
                                            </div>
                                            <span>Connect Apple</span>
                                        </button>
                                    </div>
                                </div>
                                
                                <!-- Social Sharing Preferences -->
                                <div class="border border-gray-200 rounded-lg p-4">
                                    <h3 class="font-bold mb-4">Sharing Preferences</h3>
                                    <div class="space-y-4">
                                        <div class="flex items-center">
                                            <input id="share-bookings" type="checkbox" class="w-4 h-4 text-blue-600 bg-gray-100 border-gray-300 rounded focus:ring-blue-500">
                                            <label for="share-bookings" class="ml-2 text-sm font-medium text-gray-900">
                                                Share my bookings on social media
                                            </label>
                                        </div>
                                        <div class="flex items-center">
                                            <input id="share-reviews" type="checkbox" class="w-4 h-4 text-blue-600 bg-gray-100 border-gray-300 rounded focus:ring-blue-500" checked>
                                            <label for="share-reviews" class="ml-2 text-sm font-medium text-gray-900">
                                                Share my reviews on social media
                                            </label>
                                        </div>
                                        <div class="flex items-center">
                                            <input id="promo-offers" type="checkbox" class="w-4 h-4 text-blue-600 bg-gray-100 border-gray-300 rounded focus:ring-blue-500" checked>
                                            <label for="promo-offers" class="ml-2 text-sm font-medium text-gray-900">
                                                Receive promotional offers from partners
                                            </label>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </main>
    </div>

    <!-- Address Modal -->
    <div id="addressModal" class="hidden fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center z-50">
        <div class="bg-white rounded-lg p-6 w-full max-w-2xl">
            <div class="flex justify-between items-center mb-4 sticky top-0 bg-white pt-2 pb-4">
                <h3 class="text-xl font-bold">Add New Address</h3>
                <button id="closeAddressModal" class="text-gray-500 hover:text-gray-700">
                    <i class="fas fa-times"></i>
                </button>
            </div>
            <form id="addressForm">
                <div class="space-y-4">
                    <div>
                        <label class="block text-gray-700 mb-1">Address Type</label>
                        <select class="w-full px-4 py-2 border border-gray-300 rounded-lg" required>
                            <option value="">Select type</option>
                            <option value="home">Home</option>
                            <option value="work">Work</option>
                            <option value="other">Other</option>
                        </select>
                    </div>
                    <div>
                        <label class="block text-gray-700 mb-1">Street Address</label>
                        <input type="text" class="w-full px-4 py-2 border border-gray-300 rounded-lg" required>
                    </div>
                    <div>
                        <label class="block text-gray-700 mb-1">Apt/Suite</label>
                        <input type="text" class="w-full px-4 py-2 border border-gray-300 rounded-lg">
                    </div>
                    <div class="grid grid-cols-1 gap-4">
                        <div>
                            <label class="block text-gray-700 mb-1">City</label>
                            <input type="text" class="w-full px-4 py-2 border border-gray-300 rounded-lg" required>
                        </div>
                        <div>
                            <label class="block text-gray-700 mb-1">State/Province</label>
                            <input type="text" class="w-full px-4 py-2 border border-gray-300 rounded-lg" required>
                        </div>
                    </div>
                    <div>
                        <label class="block text-gray-700 mb-1">Postal Code</label>
                        <input type="text" class="w-full px-4 py-2 border border-gray-300 rounded-lg" required>
                    </div>
                    <div>
                        <label class="block text-gray-700 mb-1">Country</label>
                        <input type="text" class="w-full px-4 py-2 border border-gray-300 rounded-lg" value="United States" required>
                    </div>
                    <div class="flex items-center">
                        <input id="defaultAddress" type="checkbox" class="w-4 h-4 text-blue-600 bg-gray-100 border-gray-300 rounded focus:ring-blue-500">
                        <label for="defaultAddress" class="ml-2 text-sm font-medium text-gray-900">
                            Set as default address
                        </label>
                    </div>
                </div>
                <div class="col-span-2 mt-6 flex justify-end space-x-3 sticky bottom-0 bg-white pt-4 pb-2">
                    <button type="button" id="cancelAddressBtn" class="px-4 py-2 border border-gray-300 rounded-lg hover:bg-gray-100">
                        Cancel
                    </button>
                    <button type="submit" class="px-4 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-700">
                        Save Address
                    </button>
                </div>
            </form>
        </div>
    </div>

    <!-- Edit Profile Modal -->
    <div id="editProfileModal" class="hidden fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center z-50">
        <div class="bg-white rounded-lg p-6 w-full max-w-md">
            <div class="flex justify-between items-center mb-4">
                <h3 class="text-xl font-bold">Edit Profile</h3>
                <button id="closeEditModal" class="text-gray-500 hover:text-gray-700">
                    <i class="fas fa-times"></i>
                </button>
            </div>
            <form id="profileForm">
                <div class="space-y-4">
                    <div>
                        <label class="block text-gray-700 mb-1"><%= user_name %></label>
                        <input type="text" class="w-full px-4 py-2 border border-gray-300 rounded-lg" value="John Doe">
                    </div>
                    <div>
                        <label class="block text-gray-700 mb-1"><%= user_name %></label>
                        <input type="email" class="w-full px-4 py-2 border border-gray-300 rounded-lg" value="john.doe@example.com">
                    </div>
                    <div>
                        <label class="block text-gray-700 mb-1">Phone</label>
                        <input type="tel" class="w-full px-4 py-2 border border-gray-300 rounded-lg" value="+1 (555) 123-4567">
                    </div>
                    <div>
                        <label class="block text-gray-700 mb-1">Date of Birth</label>
                        <input type="date" class="w-full px-4 py-2 border border-gray-300 rounded-lg" value="1985-01-15">
                    </div>
                </div>
                <div class="mt-6 flex justify-end space-x-3">
                    <button type="button" id="cancelEditBtn" class="px-4 py-2 border border-gray-300 rounded-lg hover:bg-gray-100">
                        Cancel
                    </button>
                    <button type="submit" class="px-4 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-700">
                        Save Changes
                    </button>
                </div>
            </form>
        </div>
    </div>

    <script>
        // Tab switching functionality
        document.addEventListener('DOMContentLoaded', function() {
            const tabButtons = document.querySelectorAll('.tab-btn');
            const tabContents = document.querySelectorAll('.tab-content');
            
            tabButtons.forEach(button => {
                button.addEventListener('click', function() {
                    const tabId = this.getAttribute('data-tab');
                    
                    // Remove active class from all buttons and contents
                    tabButtons.forEach(btn => {
                        btn.classList.remove('text-blue-600', 'border-l-4', 'border-blue-600');
                        btn.classList.add('text-gray-700');
                    });
                    
                    tabContents.forEach(content => {
                        content.classList.remove('active');
                    });
                    
                    // Add active class to clicked button and corresponding content
                    this.classList.remove('text-gray-700');
                    this.classList.add('text-blue-600', 'border-l-4', 'border-blue-600');
                    document.getElementById(tabId).classList.add('active');
                });
            });
            
            // Profile picture upload preview
            const uploadInput = document.getElementById('uploadProfilePic');
            const profileImage = document.getElementById('profileImage');
            
            uploadInput.addEventListener('change', function(e) {
                if (e.target.files && e.target.files[0]) {
                    const reader = new FileReader();
                    
                    reader.onload = function(event) {
                        profileImage.src = event.target.result;
                    };
                    
                    reader.readAsDataURL(e.target.files[0]);
                }
            });
            
            // Notification dropdown toggle
            const notificationBtn = document.getElementById('notificationBtn');
            const notificationDropdown = document.getElementById('notificationDropdown');
            
            notificationBtn.addEventListener('click', function(e) {
                e.stopPropagation();
                notificationDropdown.classList.toggle('hidden');
            });
            
            // Close dropdown when clicking outside
            document.addEventListener('click', function(e) {
                if (!notificationDropdown.contains(e.target) && e.target !== notificationBtn) {
                    notificationDropdown.classList.add('hidden');
                }
            });
            // Notification deletion
            document.querySelectorAll('.delete-notification').forEach(button => {
                button.addEventListener('click', function(e) {
                    e.stopPropagation();
                    const notificationId = this.getAttribute('data-notification-id');
                    const notificationItem = this.closest('.p-3.border-b.border-gray-200');
                    
                    // Animation for removal
                    notificationItem.style.transition = 'all 0.3s ease';
                    notificationItem.style.opacity = '0';
                    notificationItem.style.height = '0';
                    notificationItem.style.padding = '0';
                    notificationItem.style.margin = '0';
                    notificationItem.style.border = 'none';
                    
                    // Actual removal after animation
                    setTimeout(() => {
                        notificationItem.remove();
                        
                        // Update notification count badge if no notifications left
                        const notifications = document.querySelectorAll('.p-3.border-b.border-gray-200');
                        if (notifications.length === 0) {
                            document.querySelector('.absolute.top-0.right-0').style.display = 'none';
                        }
                    }, 300);
                });
            });
            // Edit Profile Modal Handling
            const editProfileBtn = document.getElementById('editProfileBtn');
            const editProfileModal = document.getElementById('editProfileModal');
            const closeEditModal = document.getElementById('closeEditModal');
            const cancelEditBtn = document.getElementById('cancelEditBtn');
            const profileForm = document.getElementById('profileForm');

            editProfileBtn.addEventListener('click', () => {
                editProfileModal.classList.remove('hidden');
            });

            closeEditModal.addEventListener('click', () => {
                editProfileModal.classList.add('hidden');
            });

            cancelEditBtn.addEventListener('click', () => {
                editProfileModal.classList.add('hidden');
            });

            profileForm.addEventListener('submit', (e) => {
                e.preventDefault();
                
                // Get form values
                const fullName = document.querySelector('#profileForm input[type="text"]').value;
                const email = document.querySelector('#profileForm input[type="email"]').value;
                const phone = document.querySelector('#profileForm input[type="tel"]').value;
                const dob = document.querySelector('#profileForm input[type="date"]').value;
                
                // Format date for display
                const dobDate = new Date(dob);
                const formattedDob = dobDate.toLocaleDateString('en-US', {
                    month: 'long', 
                    day: 'numeric', 
                    year: 'numeric'
                });
                
                // Update profile info in the UI
                document.querySelector('#overview .grid div:nth-child(1) p').textContent = fullName;
                document.querySelector('#overview .grid div:nth-child(2) p').textContent = email;
                document.querySelector('#overview .grid div:nth-child(3) p').textContent = phone;
                document.querySelector('#overview .grid div:nth-child(4) p').textContent = formattedDob;
                
                // Update profile name in sidebar
                document.querySelector('.profile-card h2').textContent = fullName;
                
                editProfileModal.classList.add('hidden');
                alert('Profile updated successfully!');
            });

            // Close modal when clicking outside
            editProfileModal.addEventListener('click', (e) => {
                if (e.target === editProfileModal) {
                    editProfileModal.classList.add('hidden');
                }
            });
            // Address Management
            const addressModal = document.getElementById('addressModal');
            const addAddressBtn = document.getElementById('addAddressBtn');
            const closeAddressModal = document.getElementById('closeAddressModal');
            const cancelAddressBtn = document.getElementById('cancelAddressBtn');
            const addressForm = document.getElementById('addressForm');
            const addressList = document.getElementById('addressList');

            // Sample addresses data
            let addresses = [
                {
                    id: 1,
                    type: 'home',
                    icon: 'home',
                    title: 'Home Address',
                    street: '123 Main Street',
                    apt: 'Apt 4B',
                    city: 'San Francisco',
                    state: 'CA',
                    postal: '94105',
                    country: 'United States',
                    verified: true
                },
                {
                    id: 2,
                    type: 'work',
                    icon: 'briefcase',
                    title: 'Work Address',
                    street: '456 Tech Park Drive',
                    apt: 'Suite 1200',
                    city: 'San Francisco',
                    state: 'CA',
                    postal: '94107',
                    country: 'United States',
                    verified: false
                }
            ];

            // Render addresses
            function renderAddresses() {
                addressList.innerHTML = '';
                addresses.forEach(address => {
                    const addressElement = document.createElement('div');
                    addressElement.className = 'border border-gray-200 rounded-lg p-4 mb-4';
                    addressElement.innerHTML = `
                        <div class="flex justify-between items-start mb-4">
                            <h3 class="font-bold flex items-center">
                                <i class="fas fa-${address.icon} mr-2 text-blue-600"></i> ${address.title}
                            </h3>
                            <div class="flex space-x-2">
                                <button class="text-blue-600 hover:text-blue-800 edit-address" data-id="${address.id}">
                                    <i class="fas fa-edit"></i>
                                </button>
                                <button class="text-red-600 hover:text-red-800 delete-address" data-id="${address.id}">
                                    <i class="fas fa-trash"></i>
                                </button>
                            </div>
                        </div>
                        <div class="space-y-2">
                            <p class="font-medium">${address.street}</p>
                            ${address.apt ? `<p class="text-gray-600">${address.apt}</p>` : ''}
                            <p class="text-gray-600">${address.city}, ${address.state} ${address.postal}</p>
                            <p class="text-gray-600">${address.country}</p>
                        </div>
                        ${address.verified ? `
                        <div class="mt-4 pt-4 border-t border-gray-200">
                            <p class="text-sm text-gray-600">
                                <i class="fas fa-check-circle text-green-600 mr-1"></i> Verified address
                            </p>
                        </div>` : ''}
                    `;
                    addressList.appendChild(addressElement);
                });

                // Add event listeners to delete buttons
                document.querySelectorAll('.delete-address').forEach(button => {
                    button.addEventListener('click', function() {
                        const id = parseInt(this.getAttribute('data-id'));
                        addresses = addresses.filter(addr => addr.id !== id);
                        renderAddresses();
                    });
                });
            }

            // Initial render
            renderAddresses();

            // Add address button click
            addAddressBtn.addEventListener('click', () => {
                addressModal.classList.remove('hidden');
            });

            // Close address modal
            closeAddressModal.addEventListener('click', () => {
                addressModal.classList.add('hidden');
            });

            cancelAddressBtn.addEventListener('click', () => {
                addressModal.classList.add('hidden');
            });

            // Handle form submission
            addressForm.addEventListener('submit', (e) => {
                e.preventDefault();
                
                const formData = new FormData(addressForm);
                const newAddress = {
                    id: Date.now(), // Use timestamp as unique ID
                    type: formData.get('type'),
                    icon: formData.get('type') === 'work' ? 'briefcase' : 'home',
                    title: formData.get('type') === 'work' ? 'Work Address' : 
                          formData.get('type') === 'home' ? 'Home Address' : 'Other Address',
                    street: formData.get('street'),
                    apt: formData.get('apt'),
                    city: formData.get('city'),
                    state: formData.get('state'),
                    postal: formData.get('postal'),
                    country: formData.get('country'),
                    verified: false
                };

                addresses.push(newAddress);
                renderAddresses();
                addressForm.reset();
                addressModal.classList.add('hidden');
            });

            // Close modal when clicking outside
            addressModal.addEventListener('click', (e) => {
                if (e.target === addressModal) {
                    addressModal.classList.add('hidden');
                }
            });

            // Social Media Connection Dialog
            const socialMediaDialog = document.getElementById('socialMediaDialog');
            const closeSocialDialog = document.getElementById('closeSocialDialog');
            const cancelSocialConnect = document.getElementById('cancelSocialConnect');
            const socialDialogTitle = document.getElementById('socialDialogTitle');
            const socialDialogText = document.getElementById('socialDialogText');
            let currentSocialPlatform = '';

            // Handle social media connection buttons
            document.querySelectorAll('[class*="hover:bg-gray-50"]').forEach(button => {
                button.addEventListener('click', function(e) {
                    e.preventDefault();
                    const platform = this.querySelector('span').textContent.replace('Connect ', '');
                    currentSocialPlatform = platform.toLowerCase();
                    
                    // Update dialog content
                    socialDialogTitle.textContent = `Connect ${platform}`;
                    socialDialogText.textContent = `You'll be redirected to ${platform} to authorize your account.`;
                    
                    socialMediaDialog.classList.remove('hidden');
                });
            });

            // Close dialog
            closeSocialDialog.addEventListener('click', () => {
                socialMediaDialog.classList.add('hidden');
            });

            cancelSocialConnect.addEventListener('click', () => {
                socialMediaDialog.classList.add('hidden');
            });

            // Confirm connection
            document.getElementById('confirmSocialConnect').addEventListener('click', () => {
                socialMediaDialog.classList.add('hidden');
                // Here you would normally redirect to the social platform's auth page
                // For demo purposes, we'll just show an alert
                alert(`Redirecting to ${currentSocialPlatform} for authorization...`);
                
                // In a real app, you would do something like:
                // window.location.href = `/auth/${currentSocialPlatform}`;
            });

            // Close dialog when clicking outside
            socialMediaDialog.addEventListener('click', (e) => {
                if (e.target === socialMediaDialog) {
                    socialMediaDialog.classList.add('hidden');
                }
            });
        });
    </script>

    <!-- Social Media Connection Dialog -->
    <div id="socialMediaDialog" class="hidden fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center z-50">
        <div class="bg-white rounded-lg p-6 w-full max-w-md">
            <div class="flex justify-between items-center mb-4">
                <h3 id="socialDialogTitle" class="text-xl font-bold">Connect Account</h3>
                <button id="closeSocialDialog" class="text-gray-500 hover:text-gray-700">
                    <i class="fas fa-times"></i>
                </button>
            </div>
            <div class="grid grid-cols-2 gap-6">
                <p id="socialDialogText" class="text-gray-600">You'll be redirected to authorize your account.</p>
                <div class="flex justify-end space-x-3">
                    <button id="cancelSocialConnect" class="px-4 py-2 border border-gray-300 rounded-lg hover:bg-gray-100">
                        Cancel
                    </button>
                    <button id="confirmSocialConnect" class="px-4 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-700">
                        Continue
                    </button>
                </div>
            </div>
        </div>
    </div>
</body>
</html>