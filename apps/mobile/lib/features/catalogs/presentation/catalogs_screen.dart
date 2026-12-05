import 'package:drift/drift.dart' hide Column;
import 'package:enology_mobile/core/database/app_database.dart';
import 'package:enology_mobile/core/providers/database_provider.dart';
import 'package:enology_mobile/core/security/local_password_hasher.dart';
import 'package:enology_mobile/core/theme/app_theme.dart';
import 'package:enology_mobile/features/auth/presentation/auth_provider.dart';
import 'package:enology_mobile/features/catalogs/data/admin_catalogs_remote_service.dart';
import 'package:enology_mobile/features/catalogs/domain/catalog_validators.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CatalogsScreen extends ConsumerStatefulWidget {
  const CatalogsScreen({super.key});

  @override
  ConsumerState<CatalogsScreen> createState() => _CatalogsScreenState();
}

class _CatalogsScreenState extends ConsumerState<CatalogsScreen> {
  int _sectionIndex = 0;
  final _remote = AdminCatalogsRemoteService();

  Future<String?> _activeOnlineToken() async {
    final authState = ref.read(authProvider);
    if (authState.isOfflineMode) return null;
    return ref.read(authServiceProvider).readAccessToken();
  }

  Future<void> _showNewVesselDialog(AppDatabase db) async {
    final codeCtrl = TextEditingController();
    final capCtrl = TextEditingController(text: '2500');
    final unitsCtrl = TextEditingController(text: '1');
    var tipo = 'TANQUE_ACERO';
    var material = 'ACERO_INOX';
    String? dialogError;

    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => AlertDialog(
          title: const Text('Nuevo Recipiente'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextField(
                  controller: codeCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Código (ej. TQ-INOX-03)',
                  ),
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<String>(
                  initialValue: tipo,
                  isExpanded: true,
                  decoration: const InputDecoration(labelText: 'Tipo'),
                  items: const [
                    DropdownMenuItem(
                      value: 'TANQUE_ACERO',
                      child: Text(
                        'Tanque Acero',
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                    ),
                    DropdownMenuItem(
                      value: 'GRUPO_BARRICAS',
                      child: Text(
                        'Grupo de Barricas',
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                    ),
                    DropdownMenuItem(
                      value: 'CUBA_HORMIGON',
                      child: Text(
                        'Cuba de Hormigón',
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                    ),
                  ],
                  onChanged: (v) => setModalState(() => tipo = v!),
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<String>(
                  initialValue: material,
                  isExpanded: true,
                  decoration: const InputDecoration(
                    labelText: 'Material / Roble',
                  ),
                  items: const [
                    DropdownMenuItem(
                      value: 'ACERO_INOX',
                      child: Text(
                        'Acero Inoxidable',
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                    ),
                    DropdownMenuItem(
                      value: 'ROBLE_FRANCES',
                      child: Text(
                        'Roble Francés',
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                    ),
                    DropdownMenuItem(
                      value: 'ROBLE_AMERICANO',
                      child: Text(
                        'Roble Americano',
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                    ),
                    DropdownMenuItem(
                      value: 'ROBLE_MIXTO',
                      child: Text(
                        'Roble Mixto',
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                    ),
                  ],
                  onChanged: (v) => setModalState(() => material = v!),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: unitsCtrl,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Unidades (>= 1)',
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: capCtrl,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: const InputDecoration(
                    labelText: 'Capacidad total (L)',
                  ),
                ),
                if (dialogError != null) ...[
                  const SizedBox(height: 10),
                  Text(
                    dialogError!,
                    style: const TextStyle(
                      color: AppTheme.statusCritical,
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                    ),
                  ),
                ],
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancelar'),
            ),
            FilledButton(
              onPressed: () async {
                final code = codeCtrl.text.trim();
                final cap =
                    double.tryParse(capCtrl.text.replaceAll(',', '.')) ?? -1;
                final units = int.tryParse(unitsCtrl.text) ?? 0;
                final validationError = CatalogValidators.validateVessel(
                  codigo: code,
                  tipo: tipo,
                  materialRoble: material,
                  cantidadUnidades: units,
                  capacidadLitros: cap,
                );
                if (validationError != null) {
                  setModalState(() => dialogError = validationError);
                  return;
                }

                var id = uuidGenerator.v4();
                var syncStatus = 'PENDING';
                final now = DateTime.now().toUtc();

                final token = await _activeOnlineToken();
                if (token != null) {
                  try {
                    final remoteRes = await _remote.createVessel(
                      apiBaseUrl: ref.read(authProvider).apiBaseUrl,
                      token: token,
                      codigoRecipiente: code,
                      tipo: tipo,
                      materialRoble: material,
                      cantidadUnidades: units,
                      capacidadLitros: cap,
                    );
                    if (remoteRes != null && remoteRes['id'] != null) {
                      id = remoteRes['id'].toString();
                      syncStatus = 'SYNCED';
                    }
                  } on RemoteRejectedException catch (e) {
                    setModalState(() => dialogError = e.message);
                    return;
                  }
                }

                await db.transaction(() async {
                  await db.into(db.recipientes).insert(
                        RecipientesCompanion.insert(
                          id: id,
                          syncStatus: Value(syncStatus),
                          createdAt: now,
                          updatedAt: now,
                          codigoRecipiente: code,
                          tipo: tipo,
                          materialRoble: material,
                          cantidadUnidades: Value(units),
                          capacidadLitros: cap,
                        ),
                      );
                  if (syncStatus == 'PENDING') {
                    await enqueueOutbox(
                      db,
                      entidadNombre: 'recipientes',
                      entidadId: id,
                      operacion: 'CREATE',
                      payload: {
                        'id': id,
                        'codigo_recipiente': code,
                        'tipo': tipo,
                        'material_roble': material,
                        'cantidad_unidades': units,
                        'capacidad_litros': cap,
                      },
                    );
                  }
                });
                if (ctx.mounted) Navigator.pop(ctx);
              },
              child: const Text('Guardar'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _showNewProfileDialog(AppDatabase db) async {
    final nameCtrl = TextEditingController();
    final minCtrl = TextEditingController(text: '20.0');
    final maxCtrl = TextEditingController(text: '28.0');
    final deltaCtrl = TextEditingController(text: '4.0');
    final freqCtrl = TextEditingController(text: '8');
    var estilo = 'TINTO_JOVEN';
    String? dialogError;

    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => AlertDialog(
          title: const Text('Nuevo Perfil de Fermentación'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextField(
                  controller: nameCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Nombre del perfil',
                  ),
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<String>(
                  initialValue: estilo,
                  isExpanded: true,
                  decoration: const InputDecoration(
                    labelText: 'Estilo de vino',
                  ),
                  items: const [
                    DropdownMenuItem(
                      value: 'TINTO_JOVEN',
                      child: Text(
                        'Tinto Joven',
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                    ),
                    DropdownMenuItem(
                      value: 'TINTO_CRIANZA',
                      child: Text(
                        'Tinto Crianza',
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                    ),
                    DropdownMenuItem(
                      value: 'BLANCO',
                      child: Text(
                        'Blanco',
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                    ),
                    DropdownMenuItem(
                      value: 'ROSADO',
                      child: Text(
                        'Rosado',
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                    ),
                    DropdownMenuItem(
                      value: 'ESPUMOSO',
                      child: Text(
                        'Espumoso',
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                    ),
                    DropdownMenuItem(
                      value: 'DULCE_NATURAL',
                      child: Text(
                        'Dulce Natural',
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                    ),
                  ],
                  onChanged: (v) => setModalState(() => estilo = v!),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: minCtrl,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: const InputDecoration(
                          labelText: 'T. Mín (°C)',
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: TextField(
                        controller: maxCtrl,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: const InputDecoration(
                          labelText: 'T. Máx (°C)',
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: deltaCtrl,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: const InputDecoration(
                          labelText: 'Caída mín. g/L/día',
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: TextField(
                        controller: freqCtrl,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'Frec. (1–24 h)',
                        ),
                      ),
                    ),
                  ],
                ),
                if (dialogError != null) ...[
                  const SizedBox(height: 10),
                  Text(
                    dialogError!,
                    style: const TextStyle(
                      color: AppTheme.statusCritical,
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                    ),
                  ),
                ],
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancelar'),
            ),
            FilledButton(
              onPressed: () async {
                final name = nameCtrl.text.trim();
                final minT =
                    double.tryParse(minCtrl.text.replaceAll(',', '.')) ?? -1;
                final maxT =
                    double.tryParse(maxCtrl.text.replaceAll(',', '.')) ?? -1;
                final delta =
                    double.tryParse(deltaCtrl.text.replaceAll(',', '.')) ?? 0;
                final freq = int.tryParse(freqCtrl.text) ?? 0;

                final validationError =
                    CatalogValidators.validateFermentationProfile(
                  nombrePerfil: name,
                  estiloVino: estilo,
                  tempMinC: minT,
                  tempMaxC: maxT,
                  deltaDensidadMinDiaria: delta,
                  frecuenciaMedicionHoras: freq,
                );
                if (validationError != null) {
                  setModalState(() => dialogError = validationError);
                  return;
                }

                var id = uuidGenerator.v4();
                var syncStatus = 'PENDING';
                final now = DateTime.now().toUtc();

                final token = await _activeOnlineToken();
                if (token != null) {
                  try {
                    final remoteRes = await _remote.createFermentationProfile(
                      apiBaseUrl: ref.read(authProvider).apiBaseUrl,
                      token: token,
                      nombrePerfil: name,
                      estiloVino: estilo,
                      tempMinC: minT,
                      tempMaxC: maxT,
                      deltaDensidadMinDiaria: delta,
                      frecuenciaMedicionHoras: freq,
                    );
                    if (remoteRes != null && remoteRes['id'] != null) {
                      id = remoteRes['id'].toString();
                      syncStatus = 'SYNCED';
                    }
                  } on RemoteRejectedException catch (e) {
                    setModalState(() => dialogError = e.message);
                    return;
                  }
                }

                await db.transaction(() async {
                  await db.into(db.parametrosFermentacion).insert(
                        ParametrosFermentacionCompanion.insert(
                          id: id,
                          syncStatus: Value(syncStatus),
                          createdAt: now,
                          updatedAt: now,
                          nombrePerfil: name,
                          estiloVino: estilo,
                          tempMinC: minT,
                          tempMaxC: maxT,
                          deltaDensidadMinDiaria: delta,
                          frecuenciaMedicionHoras: freq,
                        ),
                      );
                  if (syncStatus == 'PENDING') {
                    await enqueueOutbox(
                      db,
                      entidadNombre: 'parametros_fermentacion',
                      entidadId: id,
                      operacion: 'CREATE',
                      payload: {
                        'id': id,
                        'nombre_perfil': name,
                        'estilo_vino': estilo,
                        'temp_min_c': minT,
                        'temp_max_c': maxT,
                        'delta_densidad_min_diaria': delta,
                        'frecuencia_medicion_horas': freq,
                      },
                    );
                  }
                });
                if (ctx.mounted) Navigator.pop(ctx);
              },
              child: const Text('Guardar'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _showNewUserDialog(AppDatabase db) async {
    final nombreCtrl = TextEditingController();
    final apellidoCtrl = TextEditingController();
    final correoCtrl = TextEditingController();
    final passwordCtrl = TextEditingController();
    var rol = 'OPERARIO';
    String? dialogError;

    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => AlertDialog(
          title: const Text('Nuevo Usuario Operativo'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextField(
                  controller: nombreCtrl,
                  decoration: const InputDecoration(labelText: 'Nombre'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: apellidoCtrl,
                  decoration: const InputDecoration(labelText: 'Apellido'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: correoCtrl,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    labelText: 'Correo electrónico',
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: passwordCtrl,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: 'Contraseña inicial (mín. 8)',
                  ),
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<String>(
                  initialValue: rol,
                  isExpanded: true,
                  decoration: const InputDecoration(labelText: 'Rol operativo'),
                  items: const [
                    DropdownMenuItem(
                      value: 'OPERARIO',
                      child: Text(
                        'Operario de Planta',
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                    ),
                    DropdownMenuItem(
                      value: 'ENOLOGO_JEFE',
                      child: Text(
                        'Enólogo Jefe',
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                    ),
                  ],
                  onChanged: (v) => setModalState(() => rol = v!),
                ),
                if (dialogError != null) ...[
                  const SizedBox(height: 10),
                  Text(
                    dialogError!,
                    style: const TextStyle(
                      color: AppTheme.statusCritical,
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                    ),
                  ),
                ],
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancelar'),
            ),
            FilledButton(
              onPressed: () async {
                final nombre = nombreCtrl.text.trim();
                final apellido = apellidoCtrl.text.trim();
                final correo = correoCtrl.text.trim().toLowerCase();
                final password = passwordCtrl.text;

                final validationError = CatalogValidators.validateNewUser(
                  nombre: nombre,
                  apellido: apellido,
                  correo: correo,
                  password: password,
                  rol: rol,
                );
                if (validationError != null) {
                  setModalState(() => dialogError = validationError);
                  return;
                }

                var id = uuidGenerator.v4();
                var syncStatus = 'PENDING';
                final now = DateTime.now().toUtc();
                final localHash = LocalPasswordHasher.hashPassword(password);

                final token = await _activeOnlineToken();
                if (token != null) {
                  try {
                    final remoteRes = await _remote.createUser(
                      apiBaseUrl: ref.read(authProvider).apiBaseUrl,
                      token: token,
                      nombre: nombre,
                      apellido: apellido,
                      correo: correo,
                      password: password,
                      rol: rol,
                    );
                    if (remoteRes != null && remoteRes['id'] != null) {
                      id = remoteRes['id'].toString();
                      syncStatus = 'SYNCED';
                    }
                  } on RemoteRejectedException catch (e) {
                    setModalState(() => dialogError = e.message);
                    return;
                  }
                }

                await db.transaction(() async {
                  await db.into(db.usuarios).insert(
                        UsuariosCompanion.insert(
                          id: id,
                          syncStatus: Value(syncStatus),
                          createdAt: now,
                          updatedAt: now,
                          nombre: nombre,
                          apellido: apellido,
                          correo: correo,
                          passwordHash: Value(localHash),
                          rol: rol,
                          estado: const Value('ACTIVO'),
                          requiereCambioPassword: const Value(false),
                          passwordUpdatedAt: Value(now),
                        ),
                      );
                  if (syncStatus == 'PENDING') {
                    await enqueueOutbox(
                      db,
                      entidadNombre: 'usuarios',
                      entidadId: id,
                      operacion: 'CREATE',
                      payload: {
                        'id': id,
                        'nombre': nombre,
                        'apellido': apellido,
                        'correo': correo,
                        'rol': rol,
                        'estado': 'ACTIVO',
                      },
                    );
                  }
                });
                if (ctx.mounted) Navigator.pop(ctx);
              },
              child: const Text('Crear Usuario'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _toggleUserStatus(AppDatabase db, UsuarioRow user) async {
    final nextStatus = user.estado == 'ACTIVO' ? 'INACTIVO' : 'ACTIVO';
    var syncStatus = 'PENDING';
    final now = DateTime.now().toUtc();

    final token = await _activeOnlineToken();
    if (token != null) {
      try {
        final remoteRes = await _remote.updateUserStatus(
          apiBaseUrl: ref.read(authProvider).apiBaseUrl,
          token: token,
          userId: user.id,
          estado: nextStatus,
        );
        if (remoteRes != null) {
          syncStatus = 'SYNCED';
        }
      } on RemoteRejectedException catch (e) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.message)),
        );
        return;
      }
    }

    await db.transaction(() async {
      await (db.update(db.usuarios)..where((u) => u.id.equals(user.id))).write(
        UsuariosCompanion(
          estado: Value(nextStatus),
          syncStatus: Value(syncStatus),
          updatedAt: Value(now),
        ),
      );
      if (syncStatus == 'PENDING') {
        await enqueueOutbox(
          db,
          entidadNombre: 'usuarios',
          entidadId: user.id,
          operacion: 'UPDATE',
          payload: {
            'id': user.id,
            'estado': nextStatus,
          },
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final db = ref.watch(appDatabaseProvider);
    final auth = ref.watch(authProvider);
    final isChief = auth.isChiefEnologist;
    final activeSection = (!isChief && _sectionIndex > 1) ? 0 : _sectionIndex;

    return Scaffold(
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: SegmentedButton<int>(
              segments: [
                const ButtonSegment(
                  value: 0,
                  label: Text('Recipientes'),
                  icon: Icon(Icons.storage),
                ),
                const ButtonSegment(
                  value: 1,
                  label: Text('Perfiles'),
                  icon: Icon(Icons.tune),
                ),
                if (isChief)
                  const ButtonSegment(
                    value: 2,
                    label: Text('Usuarios'),
                    icon: Icon(Icons.group),
                  ),
              ],
              selected: {activeSection},
              onSelectionChanged: (s) =>
                  setState(() => _sectionIndex = s.first),
            ),
          ),
          if (!isChief)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.black12,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.lock_outline, size: 18),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Vista de solo lectura (alta reservada a ENOLOGO_JEFE).',
                      ),
                    ),
                  ],
                ),
              ),
            ),
          Expanded(
            child: switch (activeSection) {
              0 => _buildVesselsList(db),
              1 => _buildProfilesList(db),
              _ => _buildUsersList(db, auth.currentUser?.id),
            },
          ),
        ],
      ),
      floatingActionButton: isChief
          ? FloatingActionButton.extended(
              onPressed: () => switch (activeSection) {
                0 => _showNewVesselDialog(db),
                1 => _showNewProfileDialog(db),
                _ => _showNewUserDialog(db),
              },
              icon: const Icon(Icons.add),
              label: Text(
                switch (activeSection) {
                  0 => 'Nuevo Recipiente',
                  1 => 'Nuevo Perfil',
                  _ => 'Nuevo Usuario',
                },
              ),
            )
          : null,
    );
  }

  Widget _buildVesselsList(AppDatabase db) {
    return StreamBuilder<List<RecipienteRow>>(
      stream: (db.select(db.recipientes)
            ..where((t) => t.isDeleted.equals(false))
            ..orderBy([(t) => OrderingTerm.asc(t.codigoRecipiente)]))
          .watch(),
      builder: (context, snap) {
        final items = snap.data ?? const <RecipienteRow>[];
        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: items.length,
          itemBuilder: (context, idx) {
            final r = items[idx];
            final ratio =
                (r.volumenOcupadoLitros / r.capacidadLitros).clamp(0.0, 1.0);
            return Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            r.codigoRecipiente,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Chip(
                          label: Text(r.estado),
                          backgroundColor: r.estado == 'OCUPADO'
                              ? AppTheme.winePrimary.withValues(alpha: 0.12)
                              : AppTheme.statusOk.withValues(alpha: 0.12),
                        ),
                      ],
                    ),
                    Text(
                      '${r.tipo} • ${r.materialRoble} • ${r.cantidadUnidades} ud(s)',
                      style: const TextStyle(color: Colors.black54),
                    ),
                    const SizedBox(height: 8),
                    LinearProgressIndicator(value: ratio),
                    const SizedBox(height: 4),
                    Text(
                      '${r.volumenOcupadoLitros.toStringAsFixed(0)} / ${r.capacidadLitros.toStringAsFixed(0)} L',
                      style: Theme.of(context).textTheme.labelMedium,
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildProfilesList(AppDatabase db) {
    return StreamBuilder<List<ParametroFermentacionRow>>(
      stream: (db.select(db.parametrosFermentacion)
            ..where((t) => t.isDeleted.equals(false))
            ..orderBy([(t) => OrderingTerm.asc(t.nombrePerfil)]))
          .watch(),
      builder: (context, snap) {
        final items = snap.data ?? const <ParametroFermentacionRow>[];
        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: items.length,
          itemBuilder: (context, idx) {
            final p = items[idx];
            return Card(
              child: ListTile(
                leading: const Icon(
                  Icons.thermostat,
                  color: AppTheme.winePrimary,
                ),
                title: Text(
                  p.nombrePerfil,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(
                  '${p.estiloVino} • Rango: ${p.tempMinC.toStringAsFixed(1)}–${p.tempMaxC.toStringAsFixed(1)} °C • Δ ≥ ${p.deltaDensidadMinDiaria} g/L/día',
                ),
                trailing: Text('c/${p.frecuenciaMedicionHoras}h'),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildUsersList(AppDatabase db, String? currentUserId) {
    return StreamBuilder<List<UsuarioRow>>(
      stream: (db.select(db.usuarios)
            ..where((u) => u.isDeleted.equals(false))
            ..orderBy([(u) => OrderingTerm.asc(u.nombre)]))
          .watch(),
      builder: (context, snap) {
        final users = snap.data ?? const <UsuarioRow>[];
        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: users.length,
          itemBuilder: (context, idx) {
            final u = users[idx];
            final isSelf = u.id == currentUserId;
            final isActive = u.estado == 'ACTIVO';
            return Card(
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: isActive
                      ? AppTheme.winePrimary.withValues(alpha: 0.12)
                      : Colors.black12,
                  child: Icon(
                    u.rol == 'ENOLOGO_JEFE'
                        ? Icons.verified_user
                        : Icons.engineering,
                    color: isActive ? AppTheme.winePrimary : Colors.black45,
                  ),
                ),
                title: Text(
                  '${u.nombre} ${u.apellido}',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text('${u.correo}\n${u.rol} • ${u.estado}'),
                isThreeLine: true,
                trailing: isSelf
                    ? const Chip(label: Text('Actual'))
                    : IconButton(
                        tooltip: isActive
                            ? 'Desactivar usuario'
                            : 'Reactivar usuario',
                        onPressed: () => _toggleUserStatus(db, u),
                        icon: Icon(
                          isActive
                              ? Icons.person_off_outlined
                              : Icons.person_add_alt_1_outlined,
                          color: isActive
                              ? AppTheme.statusCritical
                              : AppTheme.statusOk,
                        ),
                      ),
              ),
            );
          },
        );
      },
    );
  }
}
