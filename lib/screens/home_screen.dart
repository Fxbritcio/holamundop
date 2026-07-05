import 'package:flutter/material.dart';
import '../data/course_data.dart';
import '../widgets/course_list_item.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        backgroundColor: const Color(0xFF101828),
        title: Row(
          children: [
            const Icon(Icons.school, color: Colors.blueAccent),
            const SizedBox(width: 12),
            const Text(
              'EduTech Academy',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(width: 40),
            _navItem('Cursos', true),
            _navItem('Blog', false),
            _navItem('Mi Panel', false),
          ],
        ),
        actions: [
          Container(
            width: 300,
            margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
            ),
            child: const TextField(
              decoration: InputDecoration(
                hintText: 'Buscar cursos...',
                prefixIcon: Icon(Icons.search, color: Colors.grey),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(vertical: 10),
              ),
            ),
          ),
          const CircleAvatar(
            backgroundColor: Colors.blueAccent,
            child: Icon(Icons.person, color: Colors.white),
          ),
          const SizedBox(width: 24),
        ],
      ),
      body: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Panel Lateral de Filtros
          Container(
            width: 260,
            padding: const EdgeInsets.all(24),
            color: Colors.white,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Filtros de Búsqueda',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 24),
                const Text(
                  'Categorías',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 12),
                _filterSwitch('Desarrollo', true),
                _filterSwitch('Datos', false),
                _filterSwitch('IA', false),
                _filterSwitch('Diseño', false),
                const Divider(height: 40),
                const Text(
                  'Nivel',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                Slider(
                  value: 0.3,
                  onChanged: (v) {},
                  activeColor: const Color(0xFF4F46E5),
                ),
              ],
            ),
          ),
          // Sección de Cuadrícula Principal (Catálogo)
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(32.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Explora nuestros cursos disponibles',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.w900,
                      color: Color(0xFF1E293B),
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Domina nuevas habilidades hoy',
                    style: TextStyle(fontSize: 18, color: Colors.grey),
                  ),
                  const SizedBox(height: 32),
                  Expanded(
                    child: GridView.builder(
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 24,
                            mainAxisSpacing: 24,
                            childAspectRatio: 2.2,
                          ),
                      itemCount: dummyCourses.length,
                      itemBuilder: (context, index) {
                        return CourseCard(course: dummyCourses[index]);
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _navItem(String title, bool isActive) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Text(
        title,
        style: TextStyle(
          color: isActive ? Colors.white : Colors.grey,
          fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
        ),
      ),
    );
  }

  Widget _filterSwitch(String title, bool value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              const Icon(Icons.folder_open, size: 18, color: Colors.grey),
              const SizedBox(width: 8),
              Text(title, style: const TextStyle(color: Color(0xFF1E293B))),
            ],
          ),
          Switch(
            value: value,
            onChanged: (v) {},
            activeColor: const Color(0xFF4F46E5),
          ),
        ],
      ),
    );
  }
}
