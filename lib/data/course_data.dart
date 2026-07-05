import 'package:flutter/material.dart';
import '../models/course.dart';

final List<Course> dummyCourses = [
  Course(
    name: 'Desarrollo en Flutter',
    duration: '40 horas',
    description:
        'Aprende a crear aplicaciones multiplataforma para iOS y Android usando Flutter y el lenguaje Dart. Incluye manejo de estado y consumo de APIs.',
    icon: Icons.phone_android,
    level: 'Intermedio',
    rating: 4.5,
    reviews: 128,
    category: 'Móvil',
    backgroundColor: const Color(0xFF1E293B),
    isDarkText: false,
  ),
  Course(
    name: 'Bases de Datos SQL',
    duration: '30 horas',
    description:
        'Domina el diseño, modelado y consultas avanzadas en bases de datos relacionales como PostgreSQL y MySQL.',
    icon: Icons.storage,
    level: 'Principiante',
    rating: 4.8,
    reviews: 95,
    category: 'Datos',
    backgroundColor: const Color(0xFF0F172A),
    isDarkText: false,
    progress: 0.65,
  ),
  Course(
    name: 'Diseño de Interfaces (UI/UX)',
    duration: '25 horas',
    description:
        'Aprende los principios del diseño de experiencia de usuario y cómo crear prototipos interactivos utilizando Figma.',
    icon: Icons.design_services,
    level: 'Intermedio',
    rating: 4.7,
    reviews: 110,
    category: 'Diseño',
    backgroundColor: Colors.white,
    isDarkText: true,
  ),
  Course(
    name: 'Inteligencia Artificial',
    duration: '60 horas',
    description:
        'Introducción a los conceptos básicos de Machine Learning, redes neuronales y procesamiento de lenguaje natural con Python.',
    icon: Icons.memory,
    level: 'Avanzado',
    rating: 4.9,
    reviews: 205,
    category: 'AI',
    backgroundColor: const Color(0xFFFFE4D6),
    isDarkText: true,
  ),
  Course(
    name: 'Desarrollo Web Frontend',
    duration: '50 horas',
    description:
        'Aprende a construir páginas web responsivas y dinámicas utilizando HTML5, CSS3, JavaScript y React.',
    icon: Icons.web,
    level: 'Principiante',
    rating: 4.6,
    reviews: 142,
    category: 'Web',
    backgroundColor: Colors.white,
    isDarkText: true,
  ),
];
