<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CARVILLA - Professional Car Repair Services</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        .service-card {
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }
        .service-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.1);
        }
        .repair-option {
            transition: all 0.3s ease;
        }
        .repair-option:hover {
            transform: scale(1.03);
        }
        .repair-option.selected {
            border-color: #3b82f6;
            box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.3);
        }
        .problem-image {
            filter: brightness(0.9);
            transition: filter 0.3s ease;
        }
        .problem-image:hover {
            filter: brightness(1);
        }
    </style>
</head>
<body class="bg-gray-50">
    <!-- Header -->
    <header class="bg-black text-white">
        <div class="container mx-auto px-4 py-6">
            <div class="flex justify-between items-center">
                <div class="flex items-center">
                    <i class="fas fa-car text-3xl mr-3 text-blue-300"></i>
                    <h1 class="text-2xl font-bold">CARVILLA Repair</h1>
                </div>
                <nav>
                    <ul class="flex space-x-6">
                        <li><a href="#" class="hover:text-blue-300 transition">Home</a></li>
                        <li><a href="#" class="hover:text-blue-300 transition">Services</a></li>
                        <li><a href="#" class="hover:text-blue-300 transition">Bookings</a></li>
                        <li><a href="#" class="hover:text-blue-300 transition">Contact</a></li>
                    </ul>
                </nav>
            </div>
        </div>
    </header>

    <!-- Hero Section -->
    <section class="bg-gradient-to-b from-blue-800 to-black-600 text-white py-16">
        <div class="container mx-auto px-4 text-center">
            <h2 class="text-4xl font-bold mb-4">Professional Car Repair Services</h2>
            <p class="text-xl mb-8 max-w-2xl mx-auto">Expert mechanics, quality parts, and reliable service to keep your vehicle running smoothly. We diagnose and fix all types of car problems.</p>
            <a href="#bookinform">
                <button class="bg-yellow-500 hover:bg-yellow-600 text-blue-900 font-bold py-3 px-8 rounded-full transition duration-300 transform hover:scale-105">
                    Book Repair Now
                </button>
            </a>
        </div>
    </section>

    <!-- Main Content -->
    <main class="container mx-auto px-4 py-12">
        <div class="flex flex-col lg:flex-row gap-12">
            <!-- Repair Service Options -->
            <div class="lg:w-1/2">
                <div class="bg-white rounded-xl shadow-lg p-6">
                    <h3 class="text-2xl font-bold mb-6 text-blue-900">Our Repair Service Packages</h3>
                    
                    <div class="space-y-4">
                        <!-- Basic Option -->
                        <div id="basic" onclick="selectService('basic')" class="repair-option p-6 border-2 border-gray-200 rounded-lg cursor-pointer hover:bg-blue-50">
                            <div class="flex justify-between items-start">
                                <div>
                                    <h4 class="text-xl font-bold text-gray-800">Basic Repair</h4>
                                    <p class="text-gray-600">Standard repair with 6-month warranty</p>
                                </div>
                                <span class="text-2xl font-bold text-blue-900">Varies</span>
                            </div>
                            <ul class="mt-4 space-y-2 text-gray-700">
                                <li class="flex items-center"><i class="fas fa-check-circle text-green-500 mr-2"></i> Standard diagnostic</li>
                                <li class="flex items-center"><i class="fas fa-check-circle text-green-500 mr-2"></i> Aftermarket or refurbished parts</li>
                                <li class="flex items-center"><i class="fas fa-check-circle text-green-500 mr-2"></i> 6-month warranty</li>
                                <li class="flex items-center"><i class="fas fa-check-circle text-green-500 mr-2"></i> Basic labor</li>
                            </ul>
                        </div>
                                                
                        <!-- Premium Option -->
                        <div id="premium" onclick="selectService('premium')" class="repair-option p-6 border-2 border-gray-200 rounded-lg cursor-pointer hover:bg-blue-50">
                            <div class="flex justify-between items-start">
                                <div>
                                    <h4 class="text-xl font-bold text-gray-800">Premium Repair</h4>
                                    <p class="text-gray-600">Quality repair with 1-year warranty</p>
                                </div>
                                <span class="text-2xl font-bold text-blue-900">Varies</span>
                            </div>
                            <ul class="mt-4 space-y-2 text-gray-700">
                                <li class="flex items-center"><i class="fas fa-check-circle text-green-500 mr-2"></i> Advanced diagnostic</li>
                                <li class="flex items-center"><i class="fas fa-check-circle text-green-500 mr-2"></i> OEM or high-quality aftermarket parts</li>
                                <li class="flex items-center"><i class="fas fa-check-circle text-green-500 mr-2"></i> 1-year warranty</li>
                                <li class="flex items-center"><i class="fas fa-check-circle text-green-500 mr-2"></i> Expert labor</li>
                                <li class="flex items-center"><i class="fas fa-check-circle text-green-500 mr-2"></i> Free follow-up inspection</li>
                            </ul>
                        </div>
                                                
                        <!-- Complete Option -->
                        <div id="complete" onclick="selectService('complete')" class="repair-option p-6 border-2 border-gray-200 rounded-lg cursor-pointer hover:bg-blue-50">
                            <div class="flex justify-between items-start">
                                <div>
                                    <h4 class="text-xl font-bold text-gray-800">Complete Repair</h4>
                                    <p class="text-gray-600">Comprehensive service with 2-year warranty</p>
                                </div>
                                <span class="text-2xl font-bold text-blue-900">Varies</span>
                            </div>
                            <ul class="mt-4 space-y-2 text-gray-700">
                                <li class="flex items-center"><i class="fas fa-check-circle text-green-500 mr-2"></i> Comprehensive diagnostic</li>
                                <li class="flex items-center"><i class="fas fa-check-circle text-green-500 mr-2"></i> Genuine OEM parts</li>
                                <li class="flex items-center"><i class="fas fa-check-circle text-green-500 mr-2"></i> 2-year warranty</li>
                                <li class="flex items-center"><i class="fas fa-check-circle text-green-500 mr-2"></i> Master technician labor</li>
                                <li class="flex items-center"><i class="fas fa-check-circle text-green-500 mr-2"></i> Free follow-up inspections (2)</li>
                                <li class="flex items-center"><i class="fas fa-check-circle text-green-500 mr-2"></i> Free loaner car (if available)</li>
                            </ul>
                        </div>
                    </div>
                </div>
                
                <!-- Diagnostic Tool -->
                <div class="bg-white rounded-xl shadow-lg p-6 mt-8">
                    <h3 class="text-2xl font-bold mb-6 text-blue-900">Not Sure What's Wrong?</h3>
                    <p class="text-gray-700 mb-4">Describe your car's symptoms and we'll help diagnose the problem:</p>
                    
                    <div class="space-y-4">
                        <div>
                            <label for="symptoms" class="block text-gray-700 font-medium mb-2">What symptoms are you experiencing?</label>
                            <textarea id="symptoms" rows="3" class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500"></textarea>
                        </div>
                        
                        <div>
                            <label for="warning-lights" class="block text-gray-700 font-medium mb-2">Any warning lights on your dashboard?</label>
                            <select id="warning-lights" class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500">
                                <option value="none">No warning lights</option>
                                <option value="check-engine">Check Engine Light</option>
                                <option value="battery">Battery/Charging Light</option>
                                <option value="oil">Oil Pressure Light</option>
                                <option value="abs">ABS Light</option>
                                <option value="airbag">Airbag Light</option>
                                <option value="multiple">Multiple Lights</option>
                            </select>
                        </div>
                        
                        <button onclick="diagnoseProblem()" class="w-full bg-blue-600 hover:bg-blue-700 text-white font-bold py-3 px-4 rounded-lg transition duration-300">
                            Get Diagnostic Help
                        </button>
                        
                        <div id="diagnosis-result" class="hidden p-4 bg-blue-50 rounded-lg text-gray-800">
                            <h4 class="font-bold mb-2">Possible Issues:</h4>
                            <p id="diagnosis-text"></p>
                            <p class="mt-2 text-sm">Note: This is a preliminary assessment. An in-person diagnostic is required for accurate diagnosis.</p>
                        </div>
                    </div>
                </div>
            </div>
                        
            <!-- Booking Form -->
            <div id="bookinform" class="lg:w-1/2">
                <div class="bg-white rounded-xl shadow-lg p-6 sticky top-6">
                    <h3 class="text-2xl font-bold mb-6 text-blue-900">Book Your Repair Service</h3>
                    
                    <form id="booking-form" class="space-y-6">
                        <div>
                            <label for="full-name" class="block text-gray-700 font-medium mb-2">Full Name</label>
                            <input type="text" id="full-name" required class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500">
                        </div>
                                                
                        <div>
                            <label for="email" class="block text-gray-700 font-medium mb-2">Email Address</label>
                            <input type="email" id="email" required class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500">
                        </div>
                                                
                        <div>
                            <label for="phone" class="block text-gray-700 font-medium mb-2">Phone Number</label>
                            <input type="tel" id="phone" required class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500">
                        </div>
                                                
                        <div>
                            <label for="car-model" class="block text-gray-700 font-medium mb-2">Car Make & Model</label>
                            <input type="text" id="car-model" required class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500">
                        </div>
                                                
                        <div>
                            <label for="car-year" class="block text-gray-700 font-medium mb-2">Car Year</label>
                            <input type="number" id="car-year" min="1900" max="2023" required class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500">
                        </div>
                                                
                        <div>
                            <label for="service-type" class="block text-gray-700 font-medium mb-2">Selected Service</label>
                            <input type="text" id="service-type" readonly value="Not selected" class="w-full px-4 py-2 border border-gray-300 rounded-lg bg-gray-100">
                        </div>
                                                
                        <div>
                            <label for="appointment-date" class="block text-gray-700 font-medium mb-2">Preferred Date</label>
                            <input type="date" id="appointment-date" required class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500">
                        </div>
                        
                        <div>
                            <label for="urgency" class="block text-gray-700 font-medium mb-2">How urgent is your repair?</label>
                            <select id="urgency" class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500">
                                <option value="normal">Normal - Can wait a few days</option>
                                <option value="soon">Soon - Need within 2-3 days</option>
                                <option value="urgent">Urgent - Need same/next day</option>
                                <option value="emergency">Emergency - Car not drivable</option>
                            </select>
                        </div>
                        
                        <div>
                            <label for="special-requests" class="block text-gray-700 font-medium mb-2">Special Requests</label>
                            <textarea id="special-requests" rows="3" class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500"></textarea>
                        </div>
                                                
                        <div id="alert-container" class="fixed top-4 right-4 z-50 w-80 hidden">
                            <div class="alert alert-success alert-dismissible fade show" role="alert">
                                <strong>Booking Confirmed!</strong> We'll contact you shortly.
                                <button type="button" class="btn-close" onclick="document.getElementById('alert-container').classList.add('hidden')"></button>
                            </div>
                        </div>
                        <button type="button" onclick="showBookingAlert()" class="w-full bg-blue-600 hover:bg-blue-700 text-white font-bold py-3 px-4 rounded-lg transition duration-300 transform hover:scale-105">
                            Confirm Booking
                        </button>
                    </form>
                </div>
            </div>
        </div>
        
        <!-- Testimonials Section -->
        <section class="mt-20">
            <h3 class="text-3xl font-bold text-center mb-12 text-blue-900">What Our Customers Say</h3>
            
            <div class="grid md:grid-cols-2 lg:grid-cols-3 gap-8">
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
                    <p class="text-gray-600">"Fixed my transmission issues when three other shops couldn't figure it out. Honest pricing and expert work. My car runs better than ever!"</p>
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
                    <p class="text-gray-600">"Quick diagnosis and repair of my electrical issues. They explained everything clearly and didn't push unnecessary services. Will definitely return."</p>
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
                    <p class="text-gray-600">"Emergency brake repair done same day. Fair price and quality work. The loaner car was a lifesaver while mine was in the shop."</p>
                </div>
            </div>
        </section>
        
        <!-- FAQ Section -->
        <section class="mt-20">
            <h3 class="text-3xl font-bold text-center mb-12 text-blue-900">Frequently Asked Questions</h3>
            
            <div class="max-w-3xl mx-auto space-y-4">
                <div class="border border-gray-200 rounded-lg overflow-hidden">
                    <button class="faq-question w-full text-left p-4 bg-gray-50 hover:bg-gray-100 font-medium flex justify-between items-center">
                        How long will my repair take?
                        <i class="fas fa-chevron-down transition-transform duration-300"></i>
                    </button>
                    <div class="faq-answer p-4 bg-white hidden">
                        <p class="text-gray-700">Repair times vary depending on the issue and service package. Basic repairs might take 2-4 hours, while complex issues could take 1-3 days. After diagnosis, we'll provide an accurate time estimate. Emergency repairs are prioritized when possible.</p>
                    </div>
                </div>
                
                <div class="border border-gray-200 rounded-lg overflow-hidden">
                    <button class="faq-question w-full text-left p-4 bg-gray-50 hover:bg-gray-100 font-medium flex justify-between items-center">
                        Do you offer warranty on repairs?
                        <i class="fas fa-chevron-down transition-transform duration-300"></i>
                    </button>
                    <div class="faq-answer p-4 bg-white hidden">
                        <p class="text-gray-700">Yes! All our repairs come with a warranty: 6 months for basic, 1 year for premium, and 2 years for complete service packages. The warranty covers both parts and labor for manufacturing defects and workmanship issues.</p>
                    </div>
                </div>
                
                <div class="border border-gray-200 rounded-lg overflow-hidden">
                    <button class="faq-question w-full text-left p-4 bg-gray-50 hover:bg-gray-100 font-medium flex justify-between items-center">
                        Can I get an estimate before committing to the repair?
                        <i class="fas fa-chevron-down transition-transform duration-300"></i>
                    </button>
                    <div class="faq-answer p-4 bg-white hidden">
                        <p class="text-gray-700">Absolutely. We provide free diagnostic estimates. After identifying the problem, we'll give you a detailed written estimate with options for different service packages before any work begins. There's no obligation to proceed with the repair.</p>
                    </div>
                </div>
                
                <div class="border border-gray-200 rounded-lg overflow-hidden">
                    <button class="faq-question w-full text-left p-4 bg-gray-50 hover:bg-gray-100 font-medium flex justify-between items-center">
                        Do you use original manufacturer parts?
                        <i class="fas fa-chevron-down transition-transform duration-300"></i>
                    </button>
                    <div class="faq-answer p-4 bg-white hidden">
                        <p class="text-gray-700">We can source original equipment manufacturer (OEM) parts if requested (Complete package includes them). We also offer high-quality aftermarket alternatives that meet or exceed OEM specifications at lower cost. We'll always discuss part options and pricing with you before proceeding.</p>
                    </div>
                </div>
                
                <div class="border border-gray-200 rounded-lg overflow-hidden">
                    <button class="faq-question w-full text-left p-4 bg-gray-50 hover:bg-gray-100 font-medium flex justify-between items-center">
                        What payment methods do you accept?
                        <i class="fas fa-chevron-down transition-transform duration-300"></i>
                    </button>
                    <div class="faq-answer p-4 bg-white hidden">
                        <p class="text-gray-700">We accept all major credit/debit cards, cash, UPI payments, and bank transfers. We also work with most major insurance companies for covered repairs and can help with warranty claims when applicable.</p>
                    </div>
                </div>
            </div>
        </section>
    </main>
        
    <!-- Footer -->
    <footer class="bg-blue-900 text-white mt-20">
        <div class="container mx-auto px-4 py-12">
            <div class="grid md:grid-cols-4 gap-8">
                <div>
                    <h4 class="text-xl font-bold mb-4">CARVILLA Repair</h4>
                    <p class="text-blue-200">Your trusted partner for professional car repair services with certified mechanics and quality parts.</p>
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
                        <li><a href="#" class="text-blue-200 hover:text-white">Engine Repair</a></li>
                        <li><a href="#" class="text-blue-200 hover:text-white">Brake Services</a></li>
                        <li><a href="#" class="text-blue-200 hover:text-white">Transmission Repair</a></li>
                        <li><a href="#" class="text-blue-200 hover:text-white">Electrical Diagnostics</a></li>
                        <li><a href="#" class="text-blue-200 hover:text-white">AC Repair</a></li>
                    </ul>
                </div>
                
                <div>
                    <h4 class="text-lg font-bold mb-4">Quick Links</h4>
                    <ul class="space-y-2">
                        <li><a href="#" class="text-blue-200 hover:text-white">About Us</a></li>
                        <li><a href="#" class="text-blue-200 hover:text-white">Our Technicians</a></li>
                        <li><a href="#" class="text-blue-200 hover:text-white">Service Packages</a></li>
                        <li><a href="#" class="text-blue-200 hover:text-white">Special Offers</a></li>
                        <li><a href="#" class="text-blue-200 hover:text-white">Contact</a></li>
                    </ul>
                </div>
                
                <div>
                    <h4 class="text-lg font-bold mb-4">Contact Us</h4>
                    <ul class="space-y-2 text-blue-200">
                        <li class="flex items-center"><i class="fas fa-map-marker-alt mr-2"></i> 456 Auto Lane, Carville</li>
                        <li class="flex items-center"><i class="fas fa-phone mr-2"></i> (555) 987-6543</li>
                        <li class="flex items-center"><i class="fas fa-envelope mr-2"></i> service@cavilla.com</li>
                        <li class="flex items-center"><i class="fas fa-clock mr-2"></i> Mon-Sat: 7:30AM - 6PM</li>
                        <li class="flex items-center"><i class="fas fa-car mr-2"></i> Emergency service available</li>
                    </ul>
                </div>
            </div>
            
            <div class="border-t border-blue-800 mt-8 pt-8 text-center text-blue-300">
                <p>&copy; 2023 CARVILLA Repair. All rights reserved.</p>
            </div>
        </div>
    </footer>

    <script>
        // Service selection functionality
        let selectedService = null;
        
        function selectService(serviceId) {
            // Remove selection from all options
            document.querySelectorAll('.repair-option').forEach(option => {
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
                case 'basic':
                    serviceTypeInput.value = 'Basic Repair (Price varies)';
                    break;
                case 'premium':
                    serviceTypeInput.value = 'Premium Repair (Price varies)';
                    break;
                case 'complete':
                    serviceTypeInput.value = 'Complete Repair (Price varies)';
                    break;
            }
            
            selectedService = serviceId;
        }
        
        // Diagnostic tool
        function diagnoseProblem() {
            const symptoms = document.getElementById('symptoms').value;
            const warningLight = document.getElementById('warning-lights').value;
            
            if (!symptoms) {
                alert('Please describe your car\'s symptoms.');
                return;
            }
            
            // Simple diagnostic logic (in a real app, this would be more sophisticated)
            let diagnosis = '';
            
            if (symptoms.toLowerCase().includes('noise') || symptoms.toLowerCase().includes('sound')) {
                if (symptoms.toLowerCase().includes('engine')) {
                    diagnosis = 'Possible engine bearing wear, timing chain issues, or valve train problems.';
                } else if (symptoms.toLowerCase().includes('brake')) {
                    diagnosis = 'Possible worn brake pads, damaged rotors, or brake hardware issues.';
                } else if (symptoms.toLowerCase().includes('suspension')) {
                    diagnosis = 'Possible worn suspension components like bushings, ball joints, or struts.';
                } else {
                    diagnosis = 'Unusual noises could indicate various mechanical issues. Needs inspection.';
                }
            } else if (symptoms.toLowerCase().includes('vibrat') || symptoms.toLowerCase().includes('shake')) {
                diagnosis = 'Possible wheel balance issues, driveline problems, or engine misfires.';
            } else if (symptoms.toLowerCase().includes('start') || symptoms.toLowerCase().includes('turn over')) {
                diagnosis = 'Possible battery, starter, or alternator issues. Could also be fuel delivery problem.';
            } else if (warningLight === 'check-engine') {
                diagnosis = 'Check engine light could indicate hundreds of possible issues. Needs diagnostic scan.';
            } else if (warningLight === 'battery') {
                diagnosis = 'Likely charging system issue - battery, alternator, or related wiring.';
            } else {
                diagnosis = 'Based on your description, we recommend a full diagnostic to pinpoint the issue.';
            }
            
            document.getElementById('diagnosis-text').textContent = diagnosis;
            document.getElementById('diagnosis-result').classList.remove('hidden');
        }
        
        // Form submission
        document.getElementById('booking-form').addEventListener('submit', function(e) {
            e.preventDefault();
            
            // Validate service selection
            if (!selectedService) {
                alert('Please select a service package.');
                return;
            }
            
            // In a real application, you would send this data to your server
            alert('Thank you for your booking! We will contact you shortly to confirm your appointment and provide an exact estimate.');
            this.reset();
            
            // Reset selections
            document.querySelectorAll('.repair-option').forEach(option => {
                option.classList.remove('selected');
                option.classList.remove('bg-blue-50');
                option.classList.add('hover:bg-blue-50');
            });
            document.getElementById('service-type').value = 'Not selected';
            document.getElementById('problem-type').value = 'Not selected';
            document.getElementById('diagnosis-result').classList.add('hidden');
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