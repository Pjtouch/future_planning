import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:future_planning/core/theme/app_colors.dart';
import 'package:future_planning/models/task.dart';
import 'package:future_planning/services/auth_service.dart';
import 'package:future_planning/services/task_repository.dart';
import 'package:future_planning/utils/date_utils.dart' as task_date;
import 'package:future_planning/utils/firestore_error_utils.dart';
import 'package:future_planning/widgets/app_header.dart';
import 'package:future_planning/widgets/shadow_container.dart';
import 'package:future_planning/widgets/task_form_dialog.dart';
import 'package:future_planning/widgets/task_item_card.dart';

class TaskListScreen extends StatefulWidget {
  const TaskListScreen({super.key});

  @override
  State<TaskListScreen> createState() => _TaskListScreenState();
}

class _TaskListScreenState extends State<TaskListScreen> {
  final _authService = AuthService();
  TaskRepository? _taskRepository;
  Stream<List<Task>>? _tasksStream;

  @override
  void initState() {
    super.initState();
    _initRepository();
  }

  void _initRepository() {
    final user = _authService.currentUser;
    if (user != null) {
      _taskRepository = TaskRepository(userId: user.uid);
      _tasksStream = _taskRepository!.watchTasks();
    }
  }

  Future<void> _openAddTaskDialog() async {
    final repository = _taskRepository;
    if (repository == null) return;

    final result = await TaskFormDialog.show(
      context: context,
      mode: TaskFormMode.add,
    );

    if (result == null) return;

    try {
      await repository.addTask(
        title: result.title,
        date: result.date,
      );
    } on FirebaseException catch (error) {
      if (!mounted) return;
      _showError(mapFirestoreError(error));
    } catch (_) {
      if (!mounted) return;
      _showError('Não foi possível adicionar a tarefa.');
    }
  }

  Future<void> _toggleComplete(Task task) async {
    final repository = _taskRepository;
    if (repository == null) return;

    try {
      await repository.toggleComplete(task);
    } on FirebaseException catch (error) {
      if (!mounted) return;
      _showError(mapFirestoreError(error));
    } catch (_) {
      if (!mounted) return;
      _showError('Não foi possível atualizar a tarefa.');
    }
  }

  Future<void> _deleteTask(String id) async {
    final repository = _taskRepository;
    if (repository == null) return;

    try {
      await repository.deleteTask(id);
    } on FirebaseException catch (error) {
      if (!mounted) return;
      _showError(mapFirestoreError(error));
    } catch (_) {
      if (!mounted) return;
      _showError('Não foi possível excluir a tarefa.');
    }
  }

  Future<void> _editTask(Task task) async {
    final repository = _taskRepository;
    if (repository == null) return;

    final result = await TaskFormDialog.show(
      context: context,
      mode: TaskFormMode.edit,
      initialTitle: task.title,
      initialDate: task.dateTime ?? task_date.parseTaskDate(task.date),
    );

    if (result == null) return;

    try {
      await repository.updateTask(
        task.copyWith(
          title: result.title,
          date: task_date.displayTaskDate(result.date),
          dateTime: result.date,
        ),
      );
    } on FirebaseException catch (error) {
      if (!mounted) return;
      _showError(mapFirestoreError(error));
    } catch (_) {
      if (!mounted) return;
      _showError('Não foi possível salvar a tarefa.');
    }
  }

  Future<void> _signOut() async {
    try {
      await _authService.signOut();
    } catch (_) {
      if (!mounted) return;
      _showError('Não foi possível sair da conta.');
    }
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  Widget _buildFirestoreError(String message) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.cloud_off_rounded,
              size: 56,
              color: AppColors.wineRed.withValues(alpha: 0.7),
            ),
            const SizedBox(height: 16),
            Text(
              'Erro ao carregar tarefas',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: AppColors.royalBlue,
                  ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              message,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.textSecondary,
                  ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tasksStream = _tasksStream;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.gradientTaskList),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: AppHeader(
                        subtitle: _authService.currentUser?.email ?? 'Suas tarefas do dia',
                      ),
                    ),
                    IconButton(
                      onPressed: _signOut,
                      tooltip: 'Sair',
                      icon: const Icon(Icons.logout_rounded),
                      color: AppColors.royalBlue,
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                ShadowContainer(
                  borderRadius: BorderRadius.circular(20),
                  shadows: [
                    BoxShadow(
                      color: AppColors.wineRed.withValues(alpha: 0.25),
                      blurRadius: 12,
                      offset: const Offset(0, 6),
                    ),
                  ],
                  child: Material(
                    color: Colors.transparent,
                    borderRadius: BorderRadius.circular(20),
                    clipBehavior: Clip.antiAlias,
                    child: InkWell(
                      onTap: _openAddTaskDialog,
                      child: Ink(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        decoration: const BoxDecoration(
                          color: AppColors.wineRed,
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.add_rounded, color: Colors.white, size: 24),
                            SizedBox(width: 8),
                            Text(
                              'Adicionar tarefa',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 0.2,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                  decoration: BoxDecoration(
                    color: AppColors.royalBlueSoft,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: AppColors.royalBlueSoft, width: 2),
                  ),
                  child: Text(
                    'Lista de tarefas:',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: AppColors.royalBlue,
                        ),
                  ),
                ),
                const SizedBox(height: 14),
                Expanded(
                  child: tasksStream == null
                      ? const Center(child: CircularProgressIndicator())
                      : StreamBuilder<List<Task>>(
                          stream: tasksStream,
                          builder: (context, snapshot) {
                            if (snapshot.hasError) {
                              final error = snapshot.error;
                              final message = error is FirebaseException
                                  ? mapFirestoreError(error)
                                  : error.toString();
                              return _buildFirestoreError(message);
                            }

                            if (snapshot.connectionState ==
                                    ConnectionState.waiting &&
                                !snapshot.hasData) {
                              return const Center(
                                child: CircularProgressIndicator(),
                              );
                            }

                            final tasks = snapshot.data ?? [];

                            if (tasks.isEmpty) {
                              return Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.task_alt_rounded,
                                      size: 64,
                                      color: AppColors.royalBlueLight
                                          .withValues(alpha: 0.5),
                                    ),
                                    const SizedBox(height: 12),
                                    Text(
                                      'Nenhuma tarefa ainda',
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleLarge
                                          ?.copyWith(
                                            color: AppColors.textSecondary,
                                          ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      'Toque em "Adicionar tarefa" para começar',
                                      style:
                                          Theme.of(context).textTheme.bodyMedium,
                                    ),
                                  ],
                                ),
                              );
                            }

                            return ListView.builder(
                              padding: const EdgeInsets.only(bottom: 24),
                              itemCount: tasks.length,
                              itemBuilder: (context, index) {
                                final task = tasks[index];
                                return TaskItemCard(
                                  title: task.title,
                                  date: task.date,
                                  isCompleted: task.isCompleted,
                                  onToggleComplete: () =>
                                      _toggleComplete(task),
                                  onDelete: () => _deleteTask(task.id),
                                  onEdit: () => _editTask(task),
                                );
                              },
                            );
                          },
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
