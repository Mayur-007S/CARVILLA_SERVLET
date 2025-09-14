<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>SPARKLE SHINE - Premium Car Wash Services</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        .service-card {
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }
        .service-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.1);
        }
        .wash-option {
            transition: all 0.3s ease;
        }
        .wash-option:hover {
            transform: scale(1.03);
        }
        .wash-option.selected {
            border-color: #3b82f6;
            box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.3);
        }
        .car-image {
            filter: brightness(0.9);
            transition: filter 0.3s ease;
        }
        .car-image:hover {
            filter: brightness(1);
        }
        .bg-foam-gradient {
            background: linear-gradient(135deg, #22d3ee 0%, #3b82f6 100%);
        }
        .testimonial-card {
            transition: transform 0.3s ease;
        }
        .testimonial-card:hover {
            transform: translateY(-5px);
        }
    </style>
</head>
<body class="bg-gray-50">
    <!-- Header -->
    <header class="bg-black text-white sticky top-0 z-50 shadow-md">
        <div class="container mx-auto px-4 py-4">
            <div class="flex justify-between items-center">
                <div class="flex items-center">
                    <i class="fas fa-car-side text-3xl mr-3 text-white"></i>
                    <h1 class="text-2xl font-bold">SPARKLE SHINE</h1>
                </div>
                <nav class="hidden md:block">
                    <ul class="flex space-x-6">
                        <li><a href="#" class="hover:text-blue-100 transition">Home</a></li>
                        <li><a href="#services" class="hover:text-blue-100 transition">Services</a></li>
                        <li><a href="#pricing" class="hover:text-blue-100 transition">Pricing</a></li>
                        <li><a href="#book" class="hover:text-blue-100 transition">Book Now</a></li>
                        <li><a href="#contact" class="hover:text-blue-100 transition">Contact</a></li>
                    </ul>
                </nav>
                <button class="md:hidden text-2xl" id="mobile-menu-button">
                    <i class="fas fa-bars"></i>
                </button>
            </div>
        </div>
        <!-- Mobile Menu -->
        <div id="mobile-menu" class="hidden md:hidden bg-blue-700 px-4 py-2">
            <ul class="space-y-2">
                <li><a href="#" class="block py-2 hover:text-blue-100">Home</a></li>
                <li><a href="#services" class="block py-2 hover:text-blue-100">Services</a></li>
                <li><a href="#pricing" class="block py-2 hover:text-blue-100">Pricing</a></li>
                <li><a href="#book" class="block py-2 hover:text-blue-100">Book Now</a></li>
                <li><a href="#contact" class="block py-2 hover:text-blue-100">Contact</a></li>
            </ul>
        </div>
    </header>

    <!-- Hero Section -->
    <section class="bg-gradient-to-b from-blue-800 to-black-600 text-white py-16">
        <div class="container mx-auto px-4 text-center">
            <h2 class="text-4xl font-bold mb-4">Premium Car Wash Services</h2>
            <p class="text-xl mb-8 max-w-2xl mx-auto">Expert detailing, eco-friendly products, and showroom shine for your vehicle. We make your car sparkle like new.</p>
            <a href="#book">
                <button class="bg-white hover:bg-blue-50 text-blue-600 font-bold py-3 px-8 rounded-full transition duration-300 transform hover:scale-105">
                    Book Wash Now
                </button>
            </a>
        </div>
    </section>

    <!-- Main Content -->
    <main class="container mx-auto px-4 py-12">
        <!-- Service Highlights -->
        <section id="services" class="mb-16">
            <h3 class="text-3xl font-bold text-center mb-12 text-blue-800">Our Car Wash Services</h3>
            
            <div class="grid md:grid-cols-3 gap-8">
                <!-- Service 1 -->
                <div class="service-card bg-white rounded-xl shadow-lg overflow-hidden">
                    <div class="h-48 bg-blue-100 flex items-center justify-center">
                        <i class="fas fa-soap text-6xl text-blue-600"></i>
                    </div>
                    <div class="p-6">
                        <h4 class="text-xl font-bold text-gray-800 mb-3">Basic Exterior Wash</h4>
                        <p class="text-gray-600 mb-4">Quick and efficient exterior cleaning to remove dirt and grime.</p>
                        <ul class="space-y-2 text-gray-700">
                            <li class="flex items-center"><i class="fas fa-check-circle text-blue-500 mr-2"></i> High-pressure rinse</li>
                            <li class="flex items-center"><i class="fas fa-check-circle text-blue-500 mr-2"></i> Foam wash</li>
                            <li class="flex items-center"><i class="fas fa-check-circle text-blue-500 mr-2"></i> Hand drying</li>
                            <li class="flex items-center"><i class="fas fa-check-circle text-blue-500 mr-2"></i> Tire shine</li>
                        </ul>
                    </div>
                </div>
                
                <!-- Service 2 -->
                <div class="service-card bg-white rounded-xl shadow-lg overflow-hidden">
                    <div class="h-48 bg-blue-100 flex items-center justify-center">
                        <i class="fas fa-spray-can text-6xl text-blue-600"></i>
                    </div>
                    <div class="p-6">
                        <h4 class="text-xl font-bold text-gray-800 mb-3">Deluxe Wash & Wax</h4>
                        <p class="text-gray-600 mb-4">Complete exterior cleaning with protective wax coating.</p>
                        <ul class="space-y-2 text-gray-700">
                            <li class="flex items-center"><i class="fas fa-check-circle text-blue-500 mr-2"></i> Everything in Basic</li>
                            <li class="flex items-center"><i class="fas fa-check-circle text-blue-500 mr-2"></i> Hand wax application</li>
                            <li class="flex items-center"><i class="fas fa-check-circle text-blue-500 mr-2"></i> Wheel cleaning</li>
                            <li class="flex items-center"><i class="fas fa-check-circle text-blue-500 mr-2"></i> Chrome polish</li>
                        </ul>
                    </div>
                </div>
                
                <!-- Service 3 -->
                <div class="service-card bg-white rounded-xl shadow-lg overflow-hidden">
                    <div class="h-48 bg-blue-100 flex items-center justify-center">
                        <i class="fas fa-car text-6xl text-blue-600"></i>
                    </div>
                    <div class="p-6">
                        <h4 class="text-xl font-bold text-gray-800 mb-3">Full Detailing</h4>
                        <p class="text-gray-600 mb-4">Comprehensive interior and exterior deep cleaning.</p>
                        <ul class="space-y-2 text-gray-700">
                            <li class="flex items-center"><i class="fas fa-check-circle text-blue-500 mr-2"></i> Everything in Deluxe</li>
                            <li class="flex items-center"><i class="fas fa-check-circle text-blue-500 mr-2"></i> Interior vacuuming</li>
                            <li class="flex items-center"><i class="fas fa-check-circle text-blue-500 mr-2"></i> Dashboard cleaning</li>
                            <li class="flex items-center"><i class="fas fa-check-circle text-blue-500 mr-2"></i> Leather conditioning</li>
                            <li class="flex items-center"><i class="fas fa-check-circle text-blue-500 mr-2"></i> Window cleaning</li>
                        </ul>
                    </div>
                </div>
            </div>
        </section>

        <!-- How It Works -->
        <section class="mb-16 bg-white rounded-xl shadow-lg p-8">
            <h3 class="text-3xl font-bold text-center mb-12 text-blue-800">How It Works</h3>
            
            <div class="grid md:grid-cols-4 gap-6">
                <!-- Step 1 -->
                <div class="text-center">
                    <div class="w-16 h-16 bg-blue-100 rounded-full flex items-center justify-center mx-auto mb-4">
                        <span class="text-blue-600 font-bold text-xl">1</span>
                    </div>
                    <h4 class="font-bold text-gray-800 mb-2">Book Online</h4>
                    <p class="text-gray-600">Select your service and schedule an appointment at your convenience.</p>
                </div>
                
                <!-- Step 2 -->
                <div class="text-center">
                    <div class="w-16 h-16 bg-blue-100 rounded-full flex items-center justify-center mx-auto mb-4">
                        <span class="text-blue-600 font-bold text-xl">2</span>
                    </div>
                    <h4 class="font-bold text-gray-800 mb-2">Arrival</h4>
                    <p class="text-gray-600">Bring your car to our facility or wait for our mobile unit to arrive.</p>
                </div>
                
                <!-- Step 3 -->
                <div class="text-center">
                    <div class="w-16 h-16 bg-blue-100 rounded-full flex items-center justify-center mx-auto mb-4">
                        <span class="text-blue-600 font-bold text-xl">3</span>
                    </div>
                    <h4 class="font-bold text-gray-800 mb-2">Expert Cleaning</h4>
                    <p class="text-gray-600">Our trained professionals will meticulously clean your vehicle.</p>
                </div>
                
                <!-- Step 4 -->
                <div class="text-center">
                    <div class="w-16 h-16 bg-blue-100 rounded-full flex items-center justify-center mx-auto mb-4">
                        <span class="text-blue-600 font-bold text-xl">4</span>
                    </div>
                    <h4 class="font-bold text-gray-800 mb-2">Enjoy</h4>
                    <p class="text-gray-600">Drive away in a spotless, fresh-smelling car with that new-car shine.</p>
                </div>
            </div>
        </section>

        <!-- Pricing Section -->
        <section id="pricing" class="mb-16">
            <h3 class="text-3xl font-bold text-center mb-12 text-blue-800">Wash Packages & Pricing</h3>
            
            <div class="bg-white rounded-xl shadow-lg p-6">
                <div class="space-y-4">
                    <!-- Basic Option -->
                    <div id="basic-wash" onclick="selectService('basic-wash')" class="wash-option p-6 border-2 border-gray-200 rounded-lg cursor-pointer hover:bg-blue-50">
                        <div class="flex justify-between items-start">
                            <div>
                                <h4 class="text-xl font-bold text-gray-800">Basic Exterior Wash</h4>
                                <p class="text-gray-600">Quick exterior cleaning for regular maintenance</p>
                            </div>
                            <span class="text-2xl font-bold text-blue-600">₹499</span>
                        </div>
                        <ul class="mt-4 space-y-2 text-gray-700">
                            <li class="flex items-center"><i class="fas fa-check-circle text-blue-500 mr-2"></i> High-pressure rinse</li>
                            <li class="flex items-center"><i class="fas fa-check-circle text-blue-500 mr-2"></i> Foam wash</li>
                            <li class="flex items-center"><i class="fas fa-check-circle text-blue-500 mr-2"></i> Hand drying</li>
                            <li class="flex items-center"><i class="fas fa-check-circle text-blue-500 mr-2"></i> Tire shine</li>
                            <li class="flex items-center"><i class="fas fa-check-circle text-blue-500 mr-2"></i> 20-30 minutes</li>
                        </ul>
                    </div>
                    
                    <!-- Deluxe Option -->
                    <div id="deluxe-wash" onclick="selectService('deluxe-wash')" class="wash-option p-6 border-2 border-gray-200 rounded-lg cursor-pointer hover:bg-blue-50">
                        <div class="flex justify-between items-start">
                            <div>
                                <h4 class="text-xl font-bold text-gray-800">Deluxe Wash & Wax</h4>
                                <p class="text-gray-600">Complete exterior with protective wax</p>
                            </div>
                            <span class="text-2xl font-bold text-blue-600">₹999</span>
                        </div>
                        <ul class="mt-4 space-y-2 text-gray-700">
                            <li class="flex items-center"><i class="fas fa-check-circle text-blue-500 mr-2"></i> Everything in Basic</li>
                            <li class="flex items-center"><i class="fas fa-check-circle text-blue-500 mr-2"></i> Hand wax application</li>
                            <li class="flex items-center"><i class="fas fa-check-circle text-blue-500 mr-2"></i> Wheel cleaning</li>
                            <li class="flex items-center"><i class="fas fa-check-circle text-blue-500 mr-2"></i> Chrome polish</li>
                            <li class="flex items-center"><i class="fas fa-check-circle text-blue-500 mr-2"></i> 45-60 minutes</li>
                        </ul>
                    </div>
                    
                    <!-- Premium Option -->
                    <div id="premium-detail" onclick="selectService('premium-detail')" class="wash-option p-6 border-2 border-gray-200 rounded-lg cursor-pointer hover:bg-blue-50">
                        <div class="flex justify-between items-start">
                            <div>
                                <h4 class="text-xl font-bold text-gray-800">Premium Full Detail</h4>
                                <p class="text-gray-600">Comprehensive interior and exterior detailing</p>
                            </div>
                            <span class="text-2xl font-bold text-blue-600">₹2,499</span>
                        </div>
                        <ul class="mt-4 space-y-2 text-gray-700">
                            <li class="flex items-center"><i class="fas fa-check-circle text-blue-500 mr-2"></i> Everything in Deluxe</li>
                            <li class="flex items-center"><i class="fas fa-check-circle text-blue-500 mr-2"></i> Interior vacuuming</li>
                            <li class="flex items-center"><i class="fas fa-check-circle text-blue-500 mr-2"></i> Dashboard cleaning</li>
                            <li class="flex items-center"><i class="fas fa-check-circle text-blue-500 mr-2"></i> Leather conditioning</li>
                            <li class="flex items-center"><i class="fas fa-check-circle text-blue-500 mr-2"></i> Window cleaning</li>
                            <li class="flex items-center"><i class="fas fa-check-circle text-blue-500 mr-2"></i> 2-3 hours</li>
                        </ul>
                    </div>
                </div>
                
                <!-- Add-on Services -->
                <div class="mt-8">
                    <h4 class="text-xl font-bold mb-4 text-gray-800">Add-on Services</h4>
                    <div class="grid md:grid-cols-2 gap-4">
                        <div class="flex items-center justify-between p-4 border border-gray-200 rounded-lg">
                            <div>
                                <h5 class="font-medium text-gray-800">Engine Bay Cleaning</h5>
                                <p class="text-sm text-gray-600">Safe degreasing and cleaning</p>
                            </div>
                            <span class="font-bold text-blue-600">₹399</span>
                        </div>
                        <div class="flex items-center justify-between p-4 border border-gray-200 rounded-lg">
                            <div>
                                <h5 class="font-medium text-gray-800">Headlight Restoration</h5>
                                <p class="text-sm text-gray-600">Remove oxidation and yellowing</p>
                            </div>
                            <span class="font-bold text-blue-600">₹599</span>
                        </div>
                        <div class="flex items-center justify-between p-4 border border-gray-200 rounded-lg">
                            <div>
                                <h5 class="font-medium text-gray-800">Odor Elimination</h5>
                                <p class="text-sm text-gray-600">Remove smoke, pet, or food odors</p>
                            </div>
                            <span class="font-bold text-blue-600">₹499</span>
                        </div>
                        <div class="flex items-center justify-between p-4 border border-gray-200 rounded-lg">
                            <div>
                                <h5 class="font-medium text-gray-800">Ceramic Coating</h5>
                                <p class="text-sm text-gray-600">Long-lasting paint protection</p>
                            </div>
                            <span class="font-bold text-blue-600">₹3,999</span>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Booking Form -->
        <section id="book" class="mb-16">
            <h3 class="text-3xl font-bold text-center mb-12 text-blue-800">Book Your Car Wash</h3>
            
            <div class="bg-white rounded-xl shadow-lg p-6">
                <form id="booking-form" class="space-y-6">
                    <div class="grid md:grid-cols-2 gap-6">
                        <div>
                            <label for="full-name" class="block text-gray-700 font-medium mb-2">Full Name</label>
                            <input type="text" id="full-name" required class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500">
                        </div>
                        
                        <div>
                            <label for="email" class="block text-gray-700 font-medium mb-2">Email Address</label>
                            <input type="email" id="email" required class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500">
                        </div>
                    </div>
                    
                    <div class="grid md:grid-cols-2 gap-6">
                        <div>
                            <label for="phone" class="block text-gray-700 font-medium mb-2">Phone Number</label>
                            <input type="tel" id="phone" required class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500">
                        </div>
                        
                        <div>
                            <label for="vehicle-type" class="block text-gray-700 font-medium mb-2">Vehicle Type</label>
                            <select id="vehicle-type" class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500">
                                <option value="sedan">Sedan</option>
                                <option value="suv">SUV</option>
                                <option value="hatchback">Hatchback</option>
                                <option value="luxury">Luxury Vehicle</option>
                                <option value="truck">Truck</option>
                                <option value="other">Other</option>
                            </select>
                        </div>
                    </div>
                    
                    <div>
                        <label for="vehicle-make" class="block text-gray-700 font-medium mb-2">Vehicle Make & Model</label>
                        <input type="text" id="vehicle-make" required class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500">
                    </div>
                    
                    <div>
                        <label for="service-type" class="block text-gray-700 font-medium mb-2">Selected Service</label>
                        <input type="text" id="service-type" readonly value="Not selected" class="w-full px-4 py-2 border border-gray-300 rounded-lg bg-gray-100">
                    </div>
                    
                    <div class="grid md:grid-cols-2 gap-6">
                        <div>
                            <label for="appointment-date" class="block text-gray-700 font-medium mb-2">Preferred Date</label>
                            <input type="date" id="appointment-date" required class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500">
                        </div>
                        
                        <div>
                            <label for="time-slot" class="block text-gray-700 font-medium mb-2">Preferred Time Slot</label>
                            <select id="time-slot" class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500">
                                <option value="morning">Morning (8AM - 11AM)</option>
                                <option value="midday">Midday (11AM - 2PM)</option>
                                <option value="afternoon">Afternoon (2PM - 5PM)</option>
                                <option value="evening">Evening (5PM - 8PM)</option>
                            </select>
                        </div>
                    </div>
                    
                    <div>
                        <label for="special-requests" class="block text-gray-700 font-medium mb-2">Special Requests</label>
                        <textarea id="special-requests" rows="3" class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500"></textarea>
                    </div>
                    
                    <div id="alert-container" class="fixed top-4 right-4 z-50 w-80 hidden">
                        <div class="bg-green-100 border border-green-400 text-green-700 px-4 py-3 rounded relative" role="alert">
                            <strong class="font-bold">Booking Confirmed!</strong>
                            <span class="block sm:inline">We'll contact you shortly.</span>
                            <span class="absolute top-0 bottom-0 right-0 px-4 py-3" onclick="document.getElementById('alert-container').classList.add('hidden')">
                                <i class="fas fa-times"></i>
                            </span>
                        </div>
                    </div>
                    
                    <button type="button" onclick="showBookingAlert()" class="w-full bg-blue-600 hover:bg-blue-700 text-white font-bold py-3 px-4 rounded-lg transition duration-300 transform hover:scale-105">
                        Confirm Booking
                    </button>
                </form>
            </div>
        </section>

        <!-- Testimonials Section -->
        <section class="mb-16">
            <h3 class="text-3xl font-bold text-center mb-12 text-blue-800">What Our Customers Say</h3>
            
            <div class="grid md:grid-cols-3 gap-8">
                <!-- Testimonial 1 -->
                <div class="testimonial-card bg-white p-6 rounded-xl shadow-lg">
                    <div class="flex items-center mb-4">
                        <div class="w-12 h-12 rounded-full bg-blue-100 flex items-center justify-center text-blue-600 font-bold text-xl mr-4">RK</div>
                        <div>
                            <h4 class="font-bold text-gray-800">Rahul K.</h4>
                            <div class="flex text-yellow-400">
                                <i class="fas fa-star"></i>
                                <i class="fas fa-star"></i>
                                <i class="fas fa-star"></i>
                                <i class="fas fa-star"></i>
                                <i class="fas fa-star"></i>
                            </div>
                        </div>
                    </div>
                    <p class="text-gray-600">"My car has never looked better! The deluxe wash made my 5-year-old sedan look brand new. The team was professional and efficient."</p>
                </div>
                
                <!-- Testimonial 2 -->
                <div class="testimonial-card bg-white p-6 rounded-xl shadow-lg">
                    <div class="flex items-center mb-4">
                        <div class="w-12 h-12 rounded-full bg-blue-100 flex items-center justify-center text-blue-600 font-bold text-xl mr-4">PM</div>
                        <div>
                            <h4 class="font-bold text-gray-800">Priya M.</h4>
                            <div class="flex text-yellow-400">
                                <i class="fas fa-star"></i>
                                <i class="fas fa-star"></i>
                                <i class="fas fa-star"></i>
                                <i class="fas fa-star"></i>
                                <i class="fas fa-star"></i>
                            </div>
                        </div>
                    </div>
                    <p class="text-gray-600">"The full detailing service removed all the stains from my kids' snacks and drinks. The interior smells fresh and looks immaculate!"</p>
                </div>
                
                <!-- Testimonial 3 -->
                <div class="testimonial-card bg-white p-6 rounded-xl shadow-lg">
                    <div class="flex items-center mb-4">
                        <div class="w-12 h-12 rounded-full bg-blue-100 flex items-center justify-center text-blue-600 font-bold text-xl mr-4">AS</div>
                        <div>
                            <h4 class="font-bold text-gray-800">Amit S.</h4>
                            <div class="flex text-yellow-400">
                                <i class="fas fa-star"></i>
                                <i class="fas fa-star"></i>
                                <i class="fas fa-star"></i>
                                <i class="fas fa-star"></i>
                                <i class="fas fa-star-half-alt"></i>
                            </div>
                        </div>
                    </div>
                    <p class="text-gray-600">"I get the basic wash every week and my car always looks great. The subscription option saves me money and keeps my car clean."</p>
                </div>
            </div>
        </section>

        <!-- FAQ Section -->
        <section class="mb-16">
            <h3 class="text-3xl font-bold text-center mb-12 text-blue-800">Frequently Asked Questions</h3>
            
            <div class="max-w-3xl mx-auto space-y-4">
                <div class="border border-gray-200 rounded-lg overflow-hidden">
                    <button class="faq-question w-full text-left p-4 bg-gray-50 hover:bg-gray-100 font-medium flex justify-between items-center">
                        How long does a car wash take?
                        <i class="fas fa-chevron-down transition-transform duration-300"></i>
                    </button>
                    <div class="faq-answer p-4 bg-white hidden">
                        <p class="text-gray-700">Service times vary by package: Basic Wash (20-30 minutes), Deluxe Wash (45-60 minutes), Full Detail (2-3 hours). Times may vary based on vehicle size and condition.</p>
                    </div>
                </div>
                
                <div class="border border-gray-200 rounded-lg overflow-hidden">
                    <button class="faq-question w-full text-left p-4 bg-gray-50 hover:bg-gray-100 font-medium flex justify-between items-center">
                        Do I need to stay with my car during the wash?
                        <i class="fas fa-chevron-down transition-transform duration-300"></i>
                    </button>
                    <div class="faq-answer p-4 bg-white hidden">
                        <p class="text-gray-700">No, you don't need to stay. Many customers drop off their vehicles and return when we call to notify them their car is ready. However, you're welcome to wait in our comfortable lounge area.</p>
                    </div>
                </div>
                
                <div class="border border-gray-200 rounded-lg overflow-hidden">
                    <button class="faq-question w-full text-left p-4 bg-gray-50 hover:bg-gray-100 font-medium flex justify-between items-center">
                        What payment methods do you accept?
                        <i class="fas fa-chevron-down transition-transform duration-300"></i>
                    </button>
                    <div class="faq-answer p-4 bg-white hidden">
                        <p class="text-gray-700">We accept all major credit/debit cards, UPI payments, net banking, and cash. Payment is due when services are completed.</p>
                    </div>
                </div>
                
                <div class="border border-gray-200 rounded-lg overflow-hidden">
                    <button class="faq-question w-full text-left p-4 bg-gray-50 hover:bg-gray-100 font-medium flex justify-between items-center">
                        How often should I get my car detailed?
                        <i class="fas fa-chevron-down transition-transform duration-300"></i>
                    </button>
                    <div class="faq-answer p-4 bg-white hidden">
                        <p class="text-gray-700">We recommend a full detail every 4-6 months for most vehicles. However, if you have children, pets, or frequently transport messy items, you may benefit from more frequent detailing (every 2-3 months).</p>
                    </div>
                </div>
                
                <div class="border border-gray-200 rounded-lg overflow-hidden">
                    <button class="faq-question w-full text-left p-4 bg-gray-50 hover:bg-gray-100 font-medium flex justify-between items-center">
                        Do you offer mobile car washing services?
                        <i class="fas fa-chevron-down transition-transform duration-300"></i>
                    </button>
                    <div class="faq-answer p-4 bg-white hidden">
                        <p class="text-gray-700">Yes! We offer mobile washing for our Basic and Deluxe packages within a 10km radius of our facility. There's a small additional fee for mobile service. Full detailing must be done at our facility.</p>
                    </div>
                </div>
            </div>
        </section>
        
        <!-- Gallery Section -->
        <section class="mb-16">
            <h3 class="text-3xl font-bold text-center mb-12 text-blue-800">Our Work Gallery</h3>
            
            <div class="grid grid-cols-2 md:grid-cols-3 lg:grid-cols-4 gap-4">
                <div class="car-image overflow-hidden rounded-lg">
                    <img src="https://images.unsplash.com/photo-1600861195091-690c92f1d2cc?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=500&q=80" alt="Car wash service" class="w-full h-48 object-cover transition-transform duration-300 hover:scale-110">
                </div>
                <div class="car-image overflow-hidden rounded-lg">
                    <img src="https://images.unsplash.com/photo-1605559424843-9e4c228bf1c2?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=500&q=80" alt="Car detailing" class="w-full h-48 object-cover transition-transform duration-300 hover:scale-110">
                </div>
                <div class="car-image overflow-hidden rounded-lg">
                    <img src="https://images.unsplash.com/photo-1502877338535-766e1452684a?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=500&q=80" alt="Car waxing" class="w-full h-48 object-cover transition-transform duration-300 hover:scale-110">
                </div>
                <div class="car-image overflow-hidden rounded-lg">
                    <img src="https://images.unsplash.com/photo-1541899481282-d53bffe3c35d?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=500&q=80" alt="Interior cleaning" class="w-full h-48 object-cover transition-transform duration-300 hover:scale-110">
                </div>
                <div class="car-image overflow-hidden rounded-lg">
                    <img src="https://images.unsplash.com/photo-1504214208698-ea1916a16b25?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=500&q=80" alt="Tire cleaning" class="w-full h-48 object-cover transition-transform duration-300 hover:scale-110">
                </div>
                <div class="car-image overflow-hidden rounded-lg">
                    <img src="https://images.unsplash.com/photo-1503376780353-7e6692767b70?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=500&q=80" alt="Luxury car wash" class="w-full h-48 object-cover transition-transform duration-300 hover:scale-110">
                </div>
                <div class="car-image overflow-hidden rounded-lg">
                    <img src="https://images.unsplash.com/photo-1489824904134-891ab64532f1?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=500&q=80" alt="Engine cleaning" class="w-full h-48 object-cover transition-transform duration-300 hover:scale-110">
                </div>
                <div class="car-image overflow-hidden rounded-lg">
                    <img src="https://images.unsplash.com/photo-1494972308805-463bc619d34e?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=500&q=80" alt="Car polishing" class="w-full h-48 object-cover transition-transform duration-300 hover:scale-110">
                </div>
            </div>
        </section>
    </main>
        
    <!-- Footer -->
    <footer id="contact" class="bg-blue-800 text-white">
        <div class="container mx-auto px-4 py-12">
            <div class="grid md:grid-cols-4 gap-8">
                <div>
                    <h4 class="text-xl font-bold mb-4">SPARKLE SHINE</h4>
                    <p class="text-blue-200">Your trusted partner for professional car wash and detailing services with certified technicians and eco-friendly products.</p>
                    <div class="flex space-x-4 mt-4">
                        <a href="#" class="text-blue-200 hover:text-white"><i class="fab fa-facebook-f"></i></a>
                        <a href="#" class="text-blue-200 hover:text-white"><i class="fab fa-twitter"></i></a>
                        <a href="#" class="text-blue-200 hover:text-white"><i class="fab fa-instagram"></i></a>
                        <a href="#" class="text-blue-200 hover:text-white"><i class="fab fa-linkedin-in"></i></a>
                    </div>
                </div>
                
                <div>
                    <h4 class="text-lg font-bold mb-4">Services</h4>
                    <ul class="space-y-2">
                        <li><a href="#" class="text-blue-200 hover:text-white">Basic Exterior Wash</a></li>
                        <li><a href="#" class="text-blue-200 hover:text-white">Deluxe Wash & Wax</a></li>
                        <li><a href="#" class="text-blue-200 hover:text-white">Full Detailing</a></li>
                        <li><a href="#" class="text-blue-200 hover:text-white">Engine Cleaning</a></li>
                        <li><a href="#" class="text-blue-200 hover:text-white">Ceramic Coating</a></li>
                    </ul>
                </div>
                
                <div>
                    <h4 class="text-lg font-bold mb-4">Quick Links</h4>
                    <ul class="space-y-2">
                        <li><a href="#" class="text-blue-200 hover:text-white">About Us</a></li>
                        <li><a href="#" class="text-blue-200 hover:text-white">Our Team</a></li>
                        <li><a href="#" class="text-blue-200 hover:text-white">Pricing</a></li>
                        <li><a href="#" class="text-blue-200 hover:text-white">Special Offers</a></li>
                        <li><a href="#" class="text-blue-200 hover:text-white">Contact</a></li>
                    </ul>
                </div>
                
                <div>
                    <h4 class="text-lg font-bold mb-4">Contact Us</h4>
                    <ul class="space-y-2 text-blue-200">
                        <li class="flex items-center"><i class="fas fa-map-marker-alt mr-2"></i> 123 Auto Lane, Mumbai</li>
                        <li class="flex items-center"><i class="fas fa-phone mr-2"></i> (022) 9876-5432</li>
                        <li class="flex items-center"><i class="fas fa-envelope mr-2"></i> hello@sparkleshine.com</li>
                        <li class="flex items-center"><i class="fas fa-clock mr-2"></i> Mon-Sat: 8AM - 8PM</li>
                        <li class="flex items-center"><i class="fas fa-calendar-alt mr-2"></i> Sunday: Emergency only</li>
                    </ul>
                </div>
            </div>
            
            <div class="border-t border-blue-700 mt-8 pt-8 text-center text-blue-300">
                <p>&copy; 2023 SPARKLE SHINE Car Wash Services. All rights reserved.</p>
            </div>
        </div>
    </footer>

    <script>
        // Mobile menu toggle
        document.getElementById('mobile-menu-button').addEventListener('click', function() {
            const menu = document.getElementById('mobile-menu');
            menu.classList.toggle('hidden');
        });

        // Service selection functionality
        let selectedService = null;
        
        function selectService(serviceId) {
            // Remove selection from all options
            document.querySelectorAll('.wash-option').forEach(option => {
                option.classList.remove('selected');
                option.classList.remove('bg-blue-50');
                option.classList.add('hover:bg-blue-50');
            });
            
            // Add selection to clicked option
            const selectedOption = document.getElementById(serviceId);
            selectedOption.classList.add('selected');
            selectedOption.classList.add('bg-blue-50');
            selectedOption.classList.remove('hover:bg-blue-50');
            
            // Update form field
            const serviceTypeInput = document.getElementById('service-type');
            switch(serviceId) {
                case 'basic-wash':
                    serviceTypeInput.value = 'Basic Exterior Wash (₹499)';
                    break;
                case 'deluxe-wash':
                    serviceTypeInput.value = 'Deluxe Wash & Wax (₹999)';
                    break;
                case 'premium-detail':
                    serviceTypeInput.value = 'Premium Full Detail (₹2,499)';
                    break;
            }
            
            selectedService = serviceId;
        }
        
        // Form submission
        document.getElementById('booking-form').addEventListener('submit', function(e) {
            e.preventDefault();
            
            // Validate service selection
            if (!selectedService) {
                alert('Please select a car wash package.');
                return;
            }
            
            // In a real application, you would send this data to your server
            alert('Thank you for your booking! We will contact you shortly to confirm your appointment.');
            this.reset();
            
            // Reset selections
            document.querySelectorAll('.wash-option').forEach(option => {
                option.classList.remove('selected');
                option.classList.remove('bg-blue-50');
                option.classList.add('hover:bg-blue-50');
            });
            document.getElementById('service-type').value = 'Not selected';
            selectedService = null;
        });
        
        // Show booking confirmation alert
        function showBookingAlert() {
            const alertContainer = document.getElementById('alert-container');
            alertContainer.classList.remove('hidden');
            
            // Hide after 5 seconds
            setTimeout(() => {
                alertContainer.classList.add('hidden');
            }, 5000);
        }

        // FAQ accordion functionality
        document.querySelectorAll('.faq-question').forEach(question => {
            question.addEventListener('click', function() {
                const answer = this.nextElementSibling;
                const icon = this.querySelector('i');
                
                // Toggle answer visibility
                answer.classList.toggle('hidden');
                
                // Rotate icon
                if (answer.classList.contains('hidden')) {
                    icon.style.transform = 'rotate(0deg)';
                } else {
                    icon.style.transform = 'rotate(180deg)';
                }
            });
        });
    </script>
</body>
</html>