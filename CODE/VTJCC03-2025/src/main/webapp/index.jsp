<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Enhancing Edge Data Deduplication</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        /* Custom animations */
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }
        
        .animate-fade-in {
            animation: fadeIn 1s ease-out forwards;
        }
        
        /* Custom styles */
        .gradient-bg {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        }
        
        .card-hover-effect {
            transition: all 0.3s ease;
        }
        
        .card-hover-effect:hover {
            transform: translateY(-10px);
            box-shadow: 0 20px 25px -5px rgba(0, 0, 0, 0.1), 0 10px 10px -5px rgba(0, 0, 0, 0.04);
        }
        
        /* Module icons styling */
        .module-icon {
            width: 80px;
            height: 80px;
            background: white;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 20px;
            box-shadow: 0 10px 15px -3px rgba(0, 0, 0, 0.1);
            transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
        }
        
        /* Smooth scrolling */
        html {
            scroll-behavior: smooth;
        }
        
        /* Gradient underline for active nav items */
        .nav-link {
            position: relative;
        }
        
        .nav-link:hover::after {
            content: '';
            position: absolute;
            bottom: -4px;
            left: 0;
            right: 0;
            height: 2px;
            background: linear-gradient(90deg, #6366f1, #8b5cf6);
            transform: scaleX(1);
        }
    </style>
</head>
<body class="font-sans bg-gray-50">
    <!-- Navigation -->
    <nav class="bg-white/95 backdrop-blur-xl shadow-sm sticky top-0 z-50 border-b border-gray-100/20 transition-all duration-300">
        <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
            <div class="flex justify-between h-24 items-center">
                <div class="flex items-center space-x-4">
                    <div class="flex-shrink-0">
                        <h1 class="text-3xl font-bold bg-gradient-to-r from-indigo-700 to-purple-700 bg-clip-text text-transparent flex items-center">
                            <span class="mr-2"></span>EdgeDedupe
                        </h1>
                    </div>
                    <div class="hidden md:flex space-x-10">
                        <a href="index.jsp" class="nav-link text-gray-700 hover:text-indigo-700 font-semibold text-lg transition-colors duration-300">Home</a>
                        <a href="#research-abstract" class="nav-link text-gray-700 hover:text-indigo-700 font-semibold text-lg transition-colors duration-300">Features</a>
                        <a href="#modules" class="nav-link text-gray-700 hover:text-indigo-700 font-semibold text-lg transition-colors duration-300">Modules</a>
                        <a href="#research" class="nav-link text-gray-700 hover:text-indigo-700 font-semibold text-lg transition-colors duration-300">Research</a>
                    </div>
                </div>
                <button class="px-8 py-3 bg-gradient-to-r from-indigo-600 to-purple-600 text-white rounded-full font-bold hover:from-indigo-700 hover:to-purple-700 transition-colors shadow-lg hover:shadow-xl transform hover:scale-[1.02]">
                    Get Started 
                </button>
            </div>
        </div>
    </nav>

    <!-- Hero Section -->
    <header class="relative overflow-hidden bg-gradient-to-br from-gray-900 via-purple-900 to-indigo-900 text-white py-32">
        <div class="max-w-7xl mx-auto px-4 text-center relative z-10">
            <div class="animate-fade-in">
                <h1 class="text-5xl md:text-7xl font-extrabold mb-6 bg-clip-text text-transparent bg-gradient-to-r from-cyan-300 to-emerald-400">
                    Edge Data Deduplication
                    <span class="block mt-4 text-lg md:text-xl font-medium opacity-80">Optimizing Storage Amidst Uncertainty</span>
                </h1>
                <p class="text-xl md:text-3xl font-medium mb-8 max-w-4xl mx-auto">
                    Robust optimization framework for mobile edge computing environments
                </p>
                <div class="flex justify-center gap-4">
                    <button class="px-8 py-4 bg-white text-indigo-900 font-bold rounded-full hover:bg-gray-100 transition-all transform hover:scale-105 shadow-xl hover:shadow-2xl">
                        Explore System 
                    </button>
                    <button class="px-8 py-4 border-2 border-white text-white font-bold rounded-full hover:bg-white/10 transition-all transform hover:scale-105">
                        Learn More
                    </button>
                </div>
            </div>
        </div>
        <div class="absolute inset-0 overflow-hidden">
            <div class="absolute top-0 left-0 w-full h-full bg-[url('https://storage.googleapis.com/workspace-0f70711f-8b4e-4d94-86f1-2a93ccde5887/image/faeb600a-fe7e-423a-8e6b-f43c6bda6f9d.png')] opacity-10 bg-cover bg-center"></div>
            <div class="absolute bottom-0 left-0 right-0 h-32 bg-gradient-to-t from-gray-900/90 to-transparent"></div>
        </div>
        <div class="animate-pulse absolute top-1/4 left-1/4 w-32 h-32 rounded-full bg-cyan-400/20 blur-xl"></div>
        <div class="animate-pulse delay-500 absolute top-1/3 right-1/4 w-40 h-40 rounded-full bg-purple-400/20 blur-xl"></div>
    </header>

    <!-- Abstract Section -->
    <section class="max-w-7xl mx-auto py-16 px-4" id="research-abstract">
    <div class="bg-gradient-to-br from-blue-50 to-indigo-50 rounded-3xl p-10 shadow-lg hover:shadow-xl transition-all duration-300 transform hover:-translate-y-1">
        <h3 class="text-3xl font-bold text-gray-800 mb-6 flex items-center">
            <span class="mr-3 text-indigo-600"></span> 
            Research Abstract
        </h3>
        <div class="prose max-w-none text-gray-600">
            <p class="text-lg">
                The rise of mobile edge computing (MEC) within distributed systems has brought greater focus to managing data at the network edge. A significant challenge exists due to the limited storage capacity of edge servers contrasted with the ever-increasing demand for data storage.
            </p>
            <div class="mt-6 p-4 bg-white rounded-lg border-l-4 border-indigo-500 shadow-sm">
                <h4 class="font-bold text-indigo-700 mb-2">Key Innovation:</h4>
                <p class="text-sm">Our robust optimization framework addresses uncertainties like fluctuating data demands and potential edge server failures.</p>
            </div>
        </div>
    </div>
</section>

    <!-- Modules Section -->
    <section class="max-w-7xl mx-auto py-20 px-4" id="modules">
        <div class="text-center mb-16">
            <h2 class="text-4xl font-bold text-gray-800 mb-4">System Architecture</h2>
            <p class="text-xl text-gray-600 max-w-3xl mx-auto">
                Modular components working together to deliver robust edge data deduplication
            </p>
        </div>
        
        <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-8">
            <div class="bg-white group relative p-8 rounded-xl shadow-md hover:shadow-lg transition-all duration-300 overflow-hidden border border-gray-100 hover:border-indigo-200">
                <div class="absolute -inset-1 bg-gradient-to-br from-blue-100 to-indigo-100 opacity-0 group-hover:opacity-100 transition-opacity duration-300"></div>
                <div class="relative z-10">
                    <div class="module-icon bg-gradient-to-br from-blue-100 to-indigo-100 group-hover:from-blue-200 group-hover:to-indigo-200">
                        <img src="https://storage.googleapis.com/workspace-0f70711f-8b4e-4d94-86f1-2a93ccde5887/image/1c22b30e-1aa3-449f-a844-9ff4ace885a1.png" alt="User Module" class="w-12 h-12 transition-transform duration-500 group-hover:scale-110"/>
                    </div>
                    <h4 class="text-xl font-bold text-center text-gray-800 mb-2">User Module</h4>
                    <p class="text-gray-600 text-center text-sm opacity-90">
                        Secure authentication & access control protocols
                    </p>
                    <a href="URegistration.jsp" class="mt-4 inline-block text-indigo-600 font-medium text-sm opacity-0 group-hover:opacity-100 transition-opacity duration-300">Explore </a>
                                
                </div>
            </div>
            <div class="bg-white group relative p-8 rounded-2xl shadow-md hover:shadow-xl transition-all duration-300 overflow-hidden animate-fade-in delay-100">
                <div class="module-icon group-hover:bg-blue-100 transition-colors duration-300">
                    <img src="https://storage.googleapis.com/workspace-0f70711f-8b4e-4d94-86f1-2a93ccde5887/image/14e829c0-c700-49fb-96a2-55996582f642.png" alt="Client Module" class="transition-transform duration-500 group-hover:scale-110"/>
                </div>
                <h4 class="text-xl font-bold text-center text-gray-800 group-hover:text-blue-600 transition-colors">Client Module</h4>
                <p class="mt-3 text-gray-500 text-sm text-center opacity-0 group-hover:opacity-100 transition-opacity duration-300">
                    Data processing and request handling
                </p>
                <div class="absolute inset-0 border-2 border-transparent group-hover:border-blue-300 rounded-2xl pointer-events-none transition-all duration-500"></div>
                <a href="CRegistration.jsp" class="mt-4 inline-block text-indigo-600 font-medium text-sm opacity-0 group-hover:opacity-100 transition-opacity duration-300">Explore </a>
            </div>
            <div class="bg-white group relative p-8 rounded-2xl shadow-md hover:shadow-xl transition-all duration-300 overflow-hidden animate-fade-in delay-200">
                <div class="module-icon group-hover:bg-green-100 transition-colors duration-300">
                    <img src="https://storage.googleapis.com/workspace-0f70711f-8b4e-4d94-86f1-2a93ccde5887/image/6a4e2428-1232-4dda-8510-56b24154d284.png" alt="TPA Module" class="transition-transform duration-500 group-hover:scale-110"/>
                </div>
                <h4 class="text-xl font-bold text-center text-gray-800 group-hover:text-green-600 transition-colors">TPA Module</h4>
                <p class="mt-3 text-gray-500 text-sm text-center opacity-0 group-hover:opacity-100 transition-opacity duration-300">
                    Third-party auditing and verification
                </p>
                <div class="absolute inset-0 border-2 border-transparent group-hover:border-green-300 rounded-2xl pointer-events-none transition-all duration-500"></div>
                <a href="TPALogin.html" class="mt-4 inline-block text-indigo-600 font-medium text-sm opacity-0 group-hover:opacity-100 transition-opacity duration-300">Explore </a>
            </div>
            <div class="bg-white group relative p-8 rounded-2xl shadow-md hover:shadow-xl transition-all duration-300 overflow-hidden animate-fade-in delay-300">
                <div class="module-icon group-hover:bg-purple-100 transition-colors duration-300">
                    <img src="https://storage.googleapis.com/workspace-0f70711f-8b4e-4d94-86f1-2a93ccde5887/image/3dda80dc-d9eb-4d8a-a9a8-ba12a48df6c0.png" alt="Storage Module" class="transition-transform duration-500 group-hover:scale-110"/>
                </div>
                <h4 class="text-xl font-bold text-center text-gray-800 group-hover:text-purple-600 transition-colors">Storage Server</h4>
                <p class="mt-3 text-gray-500 text-sm text-center opacity-0 group-hover:opacity-100 transition-opacity duration-300">
                    Secure data storage with deduplication
                </p>
                <div class="absolute inset-0 border-2 border-transparent group-hover:border-purple-300 rounded-2xl pointer-events-none transition-all duration-500"></div>
                <a href="StorageServer.html" class="mt-4 inline-block text-indigo-600 font-medium text-sm opacity-0 group-hover:opacity-100 transition-opacity duration-300">Explore </a>
            </div>
        </div>
    </section>

    <!-- Footer -->
    <footer class="bg-gray-900 text-gray-400 pt-16 pb-10 border-t border-gray-700/30" id="research">
        <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
            <div class="grid grid-cols-1 md:grid-cols-5 gap-10 mb-16">
                <div class="col-span-2">
                    <h3 class="text-white text-2xl font-bold mb-6">EdgeDedupe</h3>
                    <p class="mb-6 text-gray-400">
                        Advanced edge computing solution for optimized data storage and deduplication.
                    </p>
                    <div class="flex space-x-4">
                        <a href="#" class="w-10 h-10 rounded-full bg-gray-800 hover:bg-indigo-600 flex items-center justify-center transition-colors">
                            <svg class="w-5 h-5 text-white" fill="currentColor" viewBox="0 0 24 24"><path d="M12 0c-6.626 0-12 5.373-12 12 0 5.302 3.438 9.8 8.207 11.387.599.111.793-.261.793-.577v-2.234c-3.338.726-4.033-1.416-4.033-1.416-.546-1.387-1.333-1.756-1.333-1.756-1.089-.745.083-.729.083-.729 1.205.084 1.839 1.237 1.839 1.237 1.07 1.834 2.807 1.304 3.492.997.107-.775.418-1.305.762-1.604-2.665-.305-5.467-1.334-5.467-5.931 0-1.311.469-2.381 1.236-3.221-.124-.303-.535-1.524.117-3.176 0 0 1.008-.322 3.301 1.23.957-.266 1.983-.399 3.003-.404 1.02.005 2.047.138 3.006.404 2.291-1.552 3.297-1.23 3.297-1.23.653 1.653.242 2.874.118 3.176.77.84 1.235 1.911 1.235 3.221 0 4.609-2.807 5.624-5.479 5.921.43.372.823 1.102.823 2.222v3.293c0 .319.192.694.801.576 4.765-1.589 8.199-6.086 8.199-11.386 0-6.627-5.373-12-12-12z"/></svg>
                        </a>
                        <a href="#" class="w-10 h-10 rounded-full bg-gray-800 hover:bg-blue-400 flex items-center justify-center transition-colors">
                            <svg class="w-5 h-5 text-white" fill="currentColor" viewBox="0 0 24 24"><path d="M24 4.557c-.883.392-1.832.656-2.828.775 1.017-.609 1.798-1.574 2.165-2.724-.951.564-2.005.974-3.127 1.195-.897-.957-2.178-1.555-3.594-1.555-3.179 0-5.515 2.966-4.797 6.045-4.091-.205-7.719-2.165-10.148-5.144-1.29 2.213-.669 5.108 1.523 6.574-.806-.026-1.566-.247-2.229-.616-.054 2.281 1.581 4.415 3.949 4.89-.693.188-1.452.232-2.224.084.626 1.956 2.444 3.379 4.6 3.419-2.07 1.623-4.678 2.348-7.29 2.04 2.179 1.397 4.768 2.212 7.548 2.212 9.142 0 14.307-7.721 13.995-14.646.962-.695 1.797-1.562 2.457-2.549z"/></svg>
                        </a>
                        <a href="#" class="w-10 h-10 rounded-full bg-gray-800 hover:bg-blue-700 flex items-center justify-center transition-colors">
                            <svg class="w-5 h-5 text-white" fill="currentColor" viewBox="0 0 24 24"><path d="M19 0h-14c-2.761 0-5 2.239-5 5v14c0 2.761 2.239 5 5 5h14c2.762 0 5-2.239 5-5v-14c0-2.761-2.238-5-5-5zm-11 19h-3v-11h3v11zm-1.5-12.268c-.966 0-1.75-.79-1.75-1.764s.784-1.764 1.75-1.764 1.75.79 1.75 1.764-.783 1.764-1.75 1.764zm13.5 12.268h-3v-5.604c0-3.368-4-3.113-4 0v5.604h-3v-11h3v1.765c1.396-2.586 7-2.777 7 2.476v6.759z"/></svg>
                        </a>
                    </div>
                </div>
                <div>
                    <h4 class="text-white text-lg font-semibold mb-4">Product</h4>
                    <ul class="space-y-3">
                        <li><a href="#" class="hover:text-white transition-colors">Features</a></li>
                        <li><a href="#" class="hover:text-white transition-colors">Pricing</a></li>
                        <li><a href="#" class="hover:text-white transition-colors">API</a></li>
                        <li><a href="#" class="hover:text-white transition-colors">Documentation</a></li>
                    </ul>
                </div>
                <div>
                    <h4 class="text-white text-lg font-semibold mb-4">Modules</h4>
                    <ul class="space-y-3">
                        <li><a href="#" class="hover:text-white transition-colors">User Module</a></li>
                        <li><a href="#" class="hover:text-white transition-colors">Client Module</a></li>
                        <li><a href="#" class="hover:text-white transition-colors">TPA Module</a></li>
                        <li><a href="#" class="hover:text-white transition-colors">Storage Server</a></li>
                    </ul>
                </div>
                <div>
                    <h4 class="text-white text-lg font-semibold mb-4">Company</h4>
                    <ul class="space-y-3">
                        <li><a href="#" class="hover:text-white transition-colors">About</a></li>
                        <li><a href="#" class="hover:text-white transition-colors">Blog</a></li>
                        <li><a href="#" class="hover:text-white transition-colors">Careers</a></li>
                        <li><a href="#" class="hover:text-white transition-colors">Contact</a></li>
                    </ul>
                </div>
                <div>
                    <h4 class="text-white text-lg font-semibold mb-4">Connect</h4>
                    <div class="mb-4">
                        <p class="mb-2">Email us:</p>
                        <a href="mailto:research@edgededupe.tech" class="text-indigo-400 hover:text-indigo-300">research@edgededupe.tech</a>
                    </div>
                </div>
            </div>
            <div class="border-t border-gray-800 pt-8 flex flex-col md:flex-row justify-between items-center">
                <p class="text-sm mb-4 md:mb-0">
                    &copy; 2025 Edge Data Deduplication Project. All rights reserved.
                </p>
                <div class="flex space-x-6">
                    <a href="#" class="text-sm hover:text-white transition-colors">Privacy Policy</a>
                    <a href="#" class="text-sm hover:text-white transition-colors">Terms of Service</a>
                </div>
            </div>
        </div>
    </footer>
</body>
</html>
