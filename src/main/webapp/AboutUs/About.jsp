<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>About Us - CarVilla | Online Car Counseling</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        .hero-gradient {
            background: linear-gradient(135deg, #1e3a8a 0%, #3b82f6 100%);
        }
        .stat-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.1);
        }
        .team-card:hover .team-img {
            transform: scale(1.05);
        }
        .testimonial-card {
            transition: all 0.3s ease;
        }
        .testimonial-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.1);
        }
        .timeline-item:not(:last-child)::after {
            content: '';
            position: absolute;
            left: 24px;
            top: 32px;
            height: calc(100% - 32px);
            width: 2px;
            background: #3b82f6;
        }
    </style>
</head>
<body class="font-sans antialiased text-gray-800">
    <!-- Navigation -->
    <nav class="bg-white shadow-md sticky top-0 z-50">
        <div class="container mx-auto px-4 py-3 flex justify-between items-center">
            <a href="#" class="flex items-center space-x-2">
                <i class="fas fa-car text-blue-600 text-2xl"></i>
                <span class="text-xl font-bold text-blue-800">CarVilla</span>
            </a>
            <div class="hidden md:flex space-x-8">
                <a href="#" class="text-gray-600 hover:text-blue-600">Home</a>
                <a href="#" class="text-blue-600 font-medium">About</a>
                <a href="#" class="text-gray-600 hover:text-blue-600">Services</a>
                <a href="#" class="text-gray-600 hover:text-blue-600">Blog</a>
                <a href="#" class="text-gray-600 hover:text-blue-600">Contact</a>
            </div>
            <div class="hidden md:block">
                <a href="#" class="bg-blue-600 hover:bg-blue-700 text-white px-4 py-2 rounded-md font-medium transition duration-300">Get Counseling</a>
            </div>
            <button class="md:hidden text-gray-600 focus:outline-none">
                <i class="fas fa-bars text-2xl"></i>
            </button>
        </div>
    </nav>

    <!-- Hero Section -->
    <section class="hero-gradient text-white py-20">
        <div class="container mx-auto px-4">
            <div class="max-w-4xl mx-auto text-center">
                <h1 class="text-4xl md:text-5xl font-bold mb-6">About CarVilla</h1>
                <p class="text-xl md:text-2xl mb-8 opacity-90">Your trusted partner in making informed car buying decisions since 2010</p>
                <div class="flex justify-center space-x-4">
                    <a href="#" class="bg-white text-blue-600 hover:bg-gray-100 px-6 py-3 rounded-md font-medium transition duration-300">Our Services</a>
                    <a href="#" class="border-2 border-white hover:bg-white hover:text-blue-600 px-6 py-3 rounded-md font-medium transition duration-300">Meet Our Team</a>
                </div>
            </div>
        </div>
    </section>

    <!-- Our Story -->
    <section class="py-16 bg-gray-50">
        <div class="container mx-auto px-4">
            <div class="flex flex-col md:flex-row items-center">
                <div class="md:w-1/2 mb-10 md:mb-0 md:pr-10">
                    <h2 class="text-3xl font-bold text-gray-800 mb-6">Our Story</h2>
                    <p class="text-gray-600 mb-6 leading-relaxed">
                        Founded in 2010, CarVilla began as a small team of automotive enthusiasts who noticed how overwhelming the car buying process could be for consumers. We set out to create a service that would empower buyers with expert, unbiased advice.
                    </p>
                    <p class="text-gray-600 mb-6 leading-relaxed">
                        What started as a local counseling service has grown into a nationwide platform that has helped over 50,000 customers make confident car purchasing decisions. Our mission remains the same: to provide transparent, expert guidance in the complex world of automotive purchases.
                    </p>
                    <div class="flex space-x-4">
                        <div class="bg-blue-100 p-4 rounded-lg">
                            <i class="fas fa-medal text-blue-600 text-2xl mb-2"></i>
                            <h4 class="font-bold text-gray-800">Award Winning</h4>
                            <p class="text-sm text-gray-600">5 industry awards</p>
                        </div>
                        <div class="bg-blue-100 p-4 rounded-lg">
                            <i class="fas fa-users text-blue-600 text-2xl mb-2"></i>
                            <h4 class="font-bold text-gray-800">50,000+ Clients</h4>
                            <p class="text-sm text-gray-600">Nationwide</p>
                        </div>
                    </div>
                </div>
                <div class="md:w-1/2">
                    <div class="relative rounded-xl overflow-hidden shadow-lg">
                        <img src="https://images.unsplash.com/photo-1489824904134-891ab64532f1?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1631&q=80" alt="CarVilla team discussing with clients" class="w-full h-auto">
                        <div class="absolute inset-0 bg-blue-800 opacity-20"></div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Our Mission -->
    <section class="py-16 bg-white">
        <div class="container mx-auto px-4">
            <div class="text-center mb-16">
                <h2 class="text-3xl font-bold text-gray-800 mb-4">Our Mission & Values</h2>
                <p class="text-gray-600 max-w-2xl mx-auto">Guiding principles that drive everything we do at CarVilla</p>
            </div>
            <div class="grid md:grid-cols-3 gap-8">
                <div class="bg-gray-50 p-8 rounded-xl text-center">
                    <div class="bg-blue-100 w-16 h-16 mx-auto rounded-full flex items-center justify-center mb-4">
                        <i class="fas fa-hand-holding-heart text-blue-600 text-2xl"></i>
                    </div>
                    <h3 class="text-xl font-bold text-gray-800 mb-3">Client First</h3>
                    <p class="text-gray-600">Your needs always come first. We're committed to providing advice that benefits you, not the dealerships.</p>
                </div>
                <div class="bg-gray-50 p-8 rounded-xl text-center">
                    <div class="bg-blue-100 w-16 h-16 mx-auto rounded-full flex items-center justify-center mb-4">
                        <i class="fas fa-lightbulb text-blue-600 text-2xl"></i>
                    </div>
                    <h3 class="text-xl font-bold text-gray-800 mb-3">Expert Knowledge</h3>
                    <p class="text-gray-600">Our counselors stay updated with the latest market trends, technologies, and dealership practices.</p>
                </div>
                <div class="bg-gray-50 p-8 rounded-xl text-center">
                    <div class="bg-blue-100 w-16 h-16 mx-auto rounded-full flex items-center justify-center mb-4">
                        <i class="fas fa-lock text-blue-600 text-2xl"></i>
                    </div>
                    <h3 class="text-xl font-bold text-gray-800 mb-3">Transparency</h3>
                    <p class="text-gray-600">No hidden agendas. We explain all options clearly so you can make decisions with confidence.</p>
                </div>
            </div>
        </div>
    </section>

    <!-- Stats Section -->
    <section class="py-16 bg-blue-600 text-white">
        <div class="container mx-auto px-4">
            <div class="grid md:grid-cols-4 gap-8 text-center">
                <div class="stat-card bg-white bg-opacity-10 p-8 rounded-xl transition duration-300">
                    <h3 class="text-4xl font-bold mb-2">10+</h3>
                    <p class="opacity-90">Years Experience</p>
                </div>
                <div class="stat-card bg-white bg-opacity-10 p-8 rounded-xl transition duration-300">
                    <h3 class="text-4xl font-bold mb-2">50K+</h3>
                    <p class="opacity-90">Happy Clients</p>
                </div>
                <div class="stat-card bg-white bg-opacity-10 p-8 rounded-xl transition duration-300">
                    <h3 class="text-4xl font-bold mb-2">200+</h3>
                    <p class="opacity-90">Car Models Analyzed</p>
                </div>
                <div class="stat-card bg-white bg-opacity-10 p-8 rounded-xl transition duration-300">
                    <h3 class="text-4xl font-bold mb-2">98%</h3>
                    <p class="opacity-90">Client Satisfaction</p>
                </div>
            </div>
        </div>
    </section>

    <!-- Our Team -->
    <section class="py-16 bg-gray-50">
        <div class="container mx-auto px-4">
            <div class="text-center mb-16">
                <h2 class="text-3xl font-bold text-gray-800 mb-4">Meet Our Expert Team</h2>
                <p class="text-gray-600 max-w-2xl mx-auto">Our certified car counselors bring decades of combined experience in automotive sales, financing, and mechanics</p>
            </div>
            <div class="grid md:grid-cols-3 gap-8">
                <div class="team-card bg-white rounded-xl overflow-hidden shadow-md">
                    <div class="overflow-hidden">
                        <img src="https://images.unsplash.com/photo-1560250097-0b93528c311a?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=687&q=80" alt="Michael Johnson" class="w-full h-64 object-cover team-img transition duration-500">
                    </div>
                    <div class="p-6">
                        <h3 class="text-xl font-bold text-gray-800 mb-1">Michael Johnson</h3>
                        <p class="text-blue-600 font-medium mb-4">Founder & Lead Counselor</p>
                        <p class="text-gray-600 mb-4">Former dealership manager with 15+ years experience in automotive sales and financing.</p>
                        <div class="flex space-x-3">
                            <a href="#" class="text-blue-600 hover:text-blue-800"><i class="fab fa-linkedin"></i></a>
                            <a href="#" class="text-blue-600 hover:text-blue-800"><i class="fab fa-twitter"></i></a>
                        </div>
                    </div>
                </div>
                <div class="team-card bg-white rounded-xl overflow-hidden shadow-md">
                    <div class="overflow-hidden">
                        <img src="https://images.unsplash.com/photo-1573496359142-b8d87734a5aa?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=688&q=80" alt="Sarah Williams" class="w-full h-64 object-cover team-img transition duration-500">
                    </div>
                    <div class="p-6">
                        <h3 class="text-xl font-bold text-gray-800 mb-1">Sarah Williams</h3>
                        <p class="text-blue-600 font-medium mb-4">Senior Car Specialist</p>
                        <p class="text-gray-600 mb-4">Certified mechanic and automotive journalist with deep knowledge of vehicle reliability.</p>
                        <div class="flex space-x-3">
                            <a href="#" class="text-blue-600 hover:text-blue-800"><i class="fab fa-linkedin"></i></a>
                            <a href="#" class="text-blue-600 hover:text-blue-800"><i class="fab fa-twitter"></i></a>
                        </div>
                    </div>
                </div>
                <div class="team-card bg-white rounded-xl overflow-hidden shadow-md">
                    <div class="overflow-hidden">
                        <img src="https://images.unsplash.com/photo-1568602471122-7832951cc4c5?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1470&q=80" alt="David Chen" class="w-full h-64 object-cover team-img transition duration-500">
                    </div>
                    <div class="p-6">
                        <h3 class="text-xl font-bold text-gray-800 mb-1">David Chen</h3>
                        <p class="text-blue-600 font-medium mb-4">Finance Expert</p>
                        <p class="text-gray-600 mb-4">Former bank loan officer specializing in auto financing and lease negotiations.</p>
                        <div class="flex space-x-3">
                            <a href="#" class="text-blue-600 hover:text-blue-800"><i class="fab fa-linkedin"></i></a>
                            <a href="#" class="text-blue-600 hover:text-blue-800"><i class="fab fa-twitter"></i></a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Timeline -->
    <section class="py-16 bg-white">
        <div class="container mx-auto px-4">
            <div class="text-center mb-16">
                <h2 class="text-3xl font-bold text-gray-800 mb-4">Our Journey</h2>
                <p class="text-gray-600 max-w-2xl mx-auto">Key milestones in CarVilla's history</p>
            </div>
            <div class="max-w-3xl mx-auto">
                <div class="relative">
                    <!-- Timeline Item 1 -->
                    <div class="timeline-item mb-12 relative pl-16">
                        <div class="absolute left-0 top-0 w-10 h-10 rounded-full bg-blue-600 flex items-center justify-center text-white z-10">
                            <i class="fas fa-rocket"></i>
                        </div>
                        <div class="bg-gray-50 p-6 rounded-lg shadow-sm">
                            <h3 class="text-xl font-bold text-gray-800 mb-2">2010 - Founded</h3>
                            <p class="text-gray-600">CarVilla was founded by Michael Johnson with a vision to revolutionize car buying through expert counseling.</p>
                        </div>
                    </div>
                    
                    <!-- Timeline Item 2 -->
                    <div class="timeline-item mb-12 relative pl-16">
                        <div class="absolute left-0 top-0 w-10 h-10 rounded-full bg-blue-600 flex items-center justify-center text-white z-10">
                            <i class="fas fa-expand"></i>
                        </div>
                        <div class="bg-gray-50 p-6 rounded-lg shadow-sm">
                            <h3 class="text-xl font-bold text-gray-800 mb-2">2014 - National Expansion</h3>
                            <p class="text-gray-600">Expanded services nationwide after developing our online counseling platform.</p>
                        </div>
                    </div>
                    
                    <!-- Timeline Item 3 -->
                    <div class="timeline-item mb-12 relative pl-16">
                        <div class="absolute left-0 top-0 w-10 h-10 rounded-full bg-blue-600 flex items-center justify-center text-white z-10">
                            <i class="fas fa-award"></i>
                        </div>
                        <div class="bg-gray-50 p-6 rounded-lg shadow-sm">
                            <h3 class="text-xl font-bold text-gray-800 mb-2">2017 - Industry Recognition</h3>
                            <p class="text-gray-600">Received the "Best Consumer Advocacy Service" award from the Automotive Consumer Alliance.</p>
                        </div>
                    </div>
                    
                    <!-- Timeline Item 4 -->
                    <div class="timeline-item relative pl-16">
                        <div class="absolute left-0 top-0 w-10 h-10 rounded-full bg-blue-600 flex items-center justify-center text-white z-10">
                            <i class="fas fa-mobile-alt"></i>
                        </div>
                        <div class="bg-gray-50 p-6 rounded-lg shadow-sm">
                            <h3 class="text-xl font-bold text-gray-800 mb-2">2022 - Mobile App Launch</h3>
                            <p class="text-gray-600">Launched our award-winning mobile app, making car counseling accessible anytime, anywhere.</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Testimonials -->
    <section class="py-16 bg-blue-50">
        <div class="container mx-auto px-4">
            <div class="text-center mb-16">
                <h2 class="text-3xl font-bold text-gray-800 mb-4">What Our Clients Say</h2>
                <p class="text-gray-600 max-w-2xl mx-auto">Hear from people who've benefited from our counseling services</p>
            </div>
            <div class="grid md:grid-cols-2 lg:grid-cols-3 gap-8">
                <div class="testimonial-card bg-white p-8 rounded-xl shadow-sm">
                    <div class="flex items-center mb-4">
                        <div class="text-yellow-400 mr-2">
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                        </div>
                    </div>
                    <p class="text-gray-600 mb-6 italic">"CarVilla saved me from making a $5,000 mistake. Their counselor spotted issues with the car I was considering that even my mechanic missed!"</p>
                    <div class="flex items-center">
                        <img src="https://images.unsplash.com/photo-1494790108377-be9c29b29330?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=687&q=80" alt="Emily R." class="w-12 h-12 rounded-full object-cover mr-4">
                        <div>
                            <h4 class="font-bold text-gray-800">Emily R.</h4>
                            <p class="text-sm text-gray-600">First-time buyer</p>
                        </div>
                    </div>
                </div>
                <div class="testimonial-card bg-white p-8 rounded-xl shadow-sm">
                    <div class="flex items-center mb-4">
                        <div class="text-yellow-400 mr-2">
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                        </div>
                    </div>
                    <p class="text-gray-600 mb-6 italic">"As a small business owner, I needed reliable fleet vehicles. CarVilla's team helped me negotiate a package deal that saved my company over $15,000 annually."</p>
                    <div class="flex items-center">
                        <img src="https://images.unsplash.com/photo-1560250097-0b93528c311a?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=687&q=80" alt="James T." class="w-12 h-12 rounded-full object-cover mr-4">
                        <div>
                            <h4 class="font-bold text-gray-800">James T.</h4>
                            <p class="text-sm text-gray-600">Business Owner</p>
                        </div>
                    </div>
                </div>
                <div class="testimonial-card bg-white p-8 rounded-xl shadow-sm">
                    <div class="flex items-center mb-4">
                        <div class="text-yellow-400 mr-2">
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                        </div>
                    </div>
                    <p class="text-gray-600 mb-6 italic">"The financing advice alone was worth ten times what I paid. I got a loan at 2.9% when the dealership was trying to push me into 5.9%!"</p>
                    <div class="flex items-center">
                        <img src="https://images.unsplash.com/photo-1573496359142-b8d87734a5aa?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=688&q=80" alt="Maria G." class="w-12 h-12 rounded-full object-cover mr-4">
                        <div>
                            <h4 class="font-bold text-gray-800">Maria G.</h4>
                            <p class="text-sm text-gray-600">Returning Client</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- CTA Section -->
    <section class="py-16 bg-blue-600 text-white">
        <div class="container mx-auto px-4">
            <div class="max-w-4xl mx-auto text-center">
                <h2 class="text-3xl md:text-4xl font-bold mb-6">Ready to Make a Smarter Car Purchase?</h2>
                <p class="text-xl opacity-90 mb-8">Let our experts guide you through the process and save you time, money, and stress.</p>
                <div class="flex flex-col sm:flex-row justify-center space-y-4 sm:space-y-0 sm:space-x-4">
                    <a href="#" class="bg-white text-blue-600 hover:bg-gray-100 px-8 py-4 rounded-md font-medium transition duration-300">Get Free Consultation</a>
                    <a href="#" class="border-2 border-white hover:bg-white hover:text-blue-600 px-8 py-4 rounded-md font-medium transition duration-300">Call Us: (800) 555-1234</a>
                </div>
            </div>
        </div>
    </section>

    <!-- Footer -->
    <footer class="bg-gray-900 text-white pt-16 pb-8">
        <div class="container mx-auto px-4">
            <div class="grid md:grid-cols-4 gap-8 mb-12">
                <div>
                    <a href="#" class="flex items-center space-x-2 mb-6">
                        <i class="fas fa-car text-blue-400 text-2xl"></i>
                        <span class="text-xl font-bold">CarVilla</span>
                    </a>
                    <p class="text-gray-400 mb-4">Your trusted partner in making informed car buying decisions since 2010.</p>
                    <div class="flex space-x-4">
                        <a href="#" class="text-gray-400 hover:text-white"><i class="fab fa-facebook-f"></i></a>
                        <a href="#" class="text-gray-400 hover:text-white"><i class="fab fa-twitter"></i></a>
                        <a href="#" class="text-gray-400 hover:text-white"><i class="fab fa-linkedin-in"></i></a>
                        <a href="#" class="text-gray-400 hover:text-white"><i class="fab fa-instagram"></i></a>
                    </div>
                </div>
                <div>
                    <h3 class="text-lg font-bold mb-6">Quick Links</h3>
                    <ul class="space-y-3">
                        <li><a href="#" class="text-gray-400 hover:text-white">Home</a></li>
                        <li><a href="#" class="text-gray-400 hover:text-white">About Us</a></li>
                        <li><a href="#" class="text-gray-400 hover:text-white">Services</a></li>
                        <li><a href="#" class="text-gray-400 hover:text-white">Blog</a></li>
                        <li><a href="#" class="text-gray-400 hover:text-white">Contact</a></li>
                    </ul>
                </div>
                <div>
                    <h3 class="text-lg font-bold mb-6">Services</h3>
                    <ul class="space-y-3">
                        <li><a href="#" class="text-gray-400 hover:text-white">New Car Counseling</a></li>
                        <li><a href="#" class="text-gray-400 hover:text-white">Used Car Evaluation</a></li>
                        <li><a href="#" class="text-gray-400 hover:text-white">Financing Advice</a></li>
                        <li><a href="#" class="text-gray-400 hover:text-white">Lease Negotiation</a></li>
                        <li><a href="#" class="text-gray-400 hover:text-white">Fleet Consulting</a></li>
                    </ul>
                </div>
                <div>
                    <h3 class="text-lg font-bold mb-6">Contact Us</h3>
                    <ul class="space-y-3 text-gray-400">
                        <li class="flex items-start">
                            <i class="fas fa-map-marker-alt mt-1 mr-3 text-blue-400"></i>
                            <span>123 Auto Drive, Suite 100<br>Detroit, MI 48201</span>
                        </li>
                        <li class="flex items-center">
                            <i class="fas fa-phone-alt mr-3 text-blue-400"></i>
                            <span>(800) 555-1234</span>
                        </li>
                        <li class="flex items-center">
                            <i class="fas fa-envelope mr-3 text-blue-400"></i>
                            <span>help@carvilla.com</span>
                        </li>
                    </ul>
                </div>
            </div>
            <div class="border-t border-gray-800 pt-8 flex flex-col md:flex-row justify-between items-center">
                <p class="text-gray-400 mb-4 md:mb-0">© 2023 CarVilla. All rights reserved.</p>
                <div class="flex space-x-6">
                    <a href="#" class="text-gray-400 hover:text-white">Privacy Policy</a>
                    <a href="#" class="text-gray-400 hover:text-white">Terms of Service</a>
                    <a href="#" class="text-gray-400 hover:text-white">Sitemap</a>
                </div>
            </div>
        </div>
    </footer>

    <script>
        // Simple JavaScript for mobile menu toggle (can be expanded)
        document.addEventListener('DOMContentLoaded', function() {
            const mobileMenuButton = document.querySelector('.md\\:hidden');
            // In a real implementation, you would add click handler to show mobile menu
        });
    </script>
</body>
</html>                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                       