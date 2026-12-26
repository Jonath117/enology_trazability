import 'package:enology_mobile/core/theme/app_theme.dart';
import 'package:enology_mobile/core/widgets/status_chip.dart';
import 'package:enology_mobile/features/auth/presentation/auth_provider.dart';
import 'package:enology_mobile/features/catalogs/domain/entities/catalog_models.dart';
import 'package:enology_mobile/features/catalogs/presentation/viewmodels/catalogs_viewmodel.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CatalogsScreen extends ConsumerStatefulWidget {
  const CatalogsScreen({super.key});

  @override
  ConsumerState<CatalogsScreen> createState() => _CatalogsScreenState();
}

class _CatalogsScreenState extends ConsumerState<CatalogsScreen> {
  int _sectionIndex = 0;

  Future<void> _showNewVesselDialog() async {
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
                final err = await ref
                    .read(catalogsViewModelProvider.notifier)
                    .createVessel(
                      codigo: codeCtrl.text,
                      tipo: tipo,
                      materialRoble: material,
                      cantidadUnidades: int.tryParse(unitsCtrl.text) ?? 0,
                      capacidadLitros:
                          double.tryParse(capCtrl.text.replaceAll(',', '.')) ??
                          -1,
                    );
                if (err != null) {
                  setModalState(() => dialogError = err);
                  return;
                }
                if (ctx.mounted) Navigator.pop(ctx);
              },
              child: const Text('Guardar'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _showNewProfileDialog() async {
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
                final err = await ref
                    .read(catalogsViewModelProvider.notifier)
                    .createFermentationProfile(
                      nombrePerfil: nameCtrl.text,
                      estiloVino: estilo,
                      tempMinC:
                          double.tryParse(minCtrl.text.replaceAll(',', '.')) ??
                          -1,
                      tempMaxC:
                          double.tryParse(maxCtrl.text.replaceAll(',', '.')) ??
                          -1,
                      deltaDensidadMinDiaria:
                          double.tryParse(
                            deltaCtrl.text.replaceAll(',', '.'),
                          ) ??
                          0,
                      frecuenciaMedicionHoras: int.tryParse(freqCtrl.text) ?? 0,
                    );
                if (err != null) {
                  setModalState(() => dialogError = err);
                  return;
                }
                if (ctx.mounted) Navigator.pop(ctx);
              },
              child: const Text('Guardar'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _showNewUserDialog() async {
    final nombreCtrl = TextEditingController();
    final apellidoCtrl = TextEditingController();
    final correoCtrl = TextEditingController();
    final passwordCtrl = TextEditingController();
    var rol = 'OPERARIO';
    var isSubmitting = false;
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
              onPressed: isSubmitting ? null : () => Navigator.pop(ctx),
              child: const Text('Cancelar'),
            ),
            FilledButton(
              onPressed: isSubmitting
                  ? null
                  : () async {
                      setModalState(() {
                        isSubmitting = true;
                        dialogError = null;
                      });
                      final err = await ref
                          .read(catalogsViewModelProvider.notifier)
                          .createUser(
                            nombre: nombreCtrl.text,
                            apellido: apellidoCtrl.text,
                            correo: correoCtrl.text,
                            password: passwordCtrl.text,
                            rol: rol,
                          );
                      if (err != null) {
                        if (ctx.mounted) {
                          setModalState(() {
                            isSubmitting = false;
                            dialogError = err;
                          });
                        }
                        return;
                      }
                      if (ctx.mounted) Navigator.pop(ctx);
                    },
              child: Text(isSubmitting ? 'Creando...' : 'Crear Usuario'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _showOfflineUserCreationBlockedDialog({
    required bool isOfflineMode,
  }) async {
    final detail = isOfflineMode
        ? 'Activa el modo Online en la barra superior (y asegúrate de haber iniciado sesión con conexión) para crear nuevos usuarios.'
        : 'Tu sesión actual se inició sin conexión. Cierra sesión y vuelve a ingresar en modo Online para crear nuevos usuarios.';

    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        icon: const Icon(
          Icons.cloud_off_outlined,
          color: AppTheme.statusWarning,
          size: 32,
        ),
        title: const Text('Conexión requerida'),
        content: Text(
          'Los usuarios nuevos deben registrarse directamente en el servidor para evitar rechazos de sincronización y conflictos de acceso.\n\n$detail',
        ),
        actions: [
          FilledButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Entendido'),
          ),
        ],
      ),
    );
  }

  Future<void> _toggleUserStatus(ManagedUserItem user) async {
    final err = await ref
        .read(catalogsViewModelProvider.notifier)
        .toggleUserStatus(user);
    if (err != null && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(err)));
    }
  }

  Future<void> _showNewParcelaDialog() async {
    final providerCtrl = TextEditingController();
    final codeCtrl = TextEditingController();
    final locationCtrl = TextEditingController();
    final varietyCtrl = TextEditingController(text: 'Tannat');
    String? dialogError;

    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => AlertDialog(
          title: const Text('Nueva Parcela / Proveedor'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextField(
                  controller: providerCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Proveedor / Viñedo',
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: codeCtrl,
                  textCapitalization: TextCapitalization.characters,
                  decoration: const InputDecoration(
                    labelText: 'Código Parcela (ej. PAR-SAM-03)',
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: locationCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Ubicación (ej. Samaipata - Sector Norte)',
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: varietyCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Variedad Principal (ej. Tannat)',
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
                final err = await ref
                    .read(catalogsViewModelProvider.notifier)
                    .createParcela(
                      nombreProveedor: providerCtrl.text,
                      codigoParcela: codeCtrl.text,
                      ubicacionVinedo: locationCtrl.text,
                      variedadPrincipal: varietyCtrl.text,
                    );
                if (err != null) {
                  setModalState(() => dialogError = err);
                  return;
                }
                if (ctx.mounted) Navigator.pop(ctx);
              },
              child: const Text('Guardar'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final auth = ref.watch(authProvider);
    final isChief = auth.isChiefEnologist;
    final activeSection = (!isChief && _sectionIndex > 2) ? 0 : _sectionIndex;

    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: Wrap(
              spacing: 8,
              runSpacing: 6,
              children: [
                ChoiceChip(
                  showCheckmark: false,
                  avatar: const Icon(Icons.storage, size: 18),
                  label: const Text('Recipientes'),
                  selected: activeSection == 0,
                  onSelected: (_) => setState(() => _sectionIndex = 0),
                ),
                ChoiceChip(
                  showCheckmark: false,
                  avatar: const Icon(Icons.tune, size: 18),
                  label: const Text('Perfiles'),
                  selected: activeSection == 1,
                  onSelected: (_) => setState(() => _sectionIndex = 1),
                ),
                ChoiceChip(
                  showCheckmark: false,
                  avatar: const Icon(Icons.landscape_outlined, size: 18),
                  label: const Text('Parcelas'),
                  selected: activeSection == 2,
                  onSelected: (_) => setState(() => _sectionIndex = 2),
                ),
                if (isChief)
                  ChoiceChip(
                    showCheckmark: false,
                    avatar: const Icon(Icons.group, size: 18),
                    label: const Text('Usuarios'),
                    selected: activeSection == 3,
                    onSelected: (_) => setState(() => _sectionIndex = 3),
                  ),
              ],
            ),
          ),
          if (!isChief)
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.margin,
                vertical: AppSpacing.xs,
              ),
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerHigh,
                  borderRadius: BorderRadius.circular(AppRadii.control),
                  border: Border.all(color: AppColors.border),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.lock_outline,
                      size: 18,
                      color: AppColors.onSurfaceVariant,
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: Text(
                        'Vista de solo lectura (alta reservada a ENOLOGO_JEFE).',
                        style: AppTypography.bodySm.copyWith(
                          color: AppColors.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          if (isChief && activeSection == 3 && !auth.hasOnlineSession)
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.margin,
                vertical: AppSpacing.xs,
              ),
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.statusWarning.withValues(alpha: 0.10),
                  border: Border.all(
                    color: AppColors.statusWarning.withValues(alpha: 0.40),
                  ),
                  borderRadius: BorderRadius.circular(AppRadii.control),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.cloud_off_outlined,
                      size: 20,
                      color: AppColors.statusWarning,
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: Text(
                        auth.isOfflineMode
                            ? 'Modo Offline activo: crear nuevos usuarios requiere conexión con el servidor para evitar rechazos al sincronizar.'
                            : 'Sesión iniciada sin conexión: cierra sesión e inicia en modo Online para registrar nuevos usuarios.',
                        style: AppTypography.labelMd.copyWith(
                          color: AppColors.statusWarning,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          Expanded(
            child: switch (activeSection) {
              0 => _buildVesselsList(),
              1 => _buildProfilesList(),
              2 => _buildParcelasList(),
              _ => _buildUsersList(auth.currentUser?.id),
            },
          ),
        ],
      ),
      floatingActionButton: isChief
          ? FloatingActionButton.extended(
              onPressed: () => switch (activeSection) {
                0 => _showNewVesselDialog(),
                1 => _showNewProfileDialog(),
                2 => _showNewParcelaDialog(),
                _ =>
                  auth.hasOnlineSession
                      ? _showNewUserDialog()
                      : _showOfflineUserCreationBlockedDialog(
                          isOfflineMode: auth.isOfflineMode,
                        ),
              },
              icon: const Icon(Icons.add),
              label: Text(switch (activeSection) {
                0 => 'Nuevo Recipiente',
                1 => 'Nuevo Perfil',
                2 => 'Nueva Parcela',
                _ => 'Nuevo Usuario',
              }),
            )
          : null,
    );
  }

  Widget _buildVesselsList() {
    final items =
        ref.watch(vesselsStreamProvider).value ?? const <VesselItem>[];
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: items.length,
      itemBuilder: (context, idx) {
        final r = items[idx];
        final ratio = (r.volumenOcupadoLitros / r.capacidadLitros).clamp(
          0.0,
          1.0,
        );
        return Card(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        r.codigoRecipiente,
                        style: AppTypography.headlineSm.copyWith(
                          color: AppColors.onSurface,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    StatusChip(
                      label: r.estado,
                      tone: r.estado == 'OCUPADO'
                          ? StatusTone.primary
                          : StatusTone.ok,
                      compact: true,
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  '${r.tipo} • ${r.materialRoble} • ${r.cantidadUnidades} ud(s)',
                  style: AppTypography.bodySm.copyWith(
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                ClipRRect(
                  borderRadius: BorderRadius.circular(AppRadii.sm),
                  child: LinearProgressIndicator(value: ratio, minHeight: 6),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  '${r.volumenOcupadoLitros.toStringAsFixed(0)} / ${r.capacidadLitros.toStringAsFixed(0)} L',
                  style: AppTypography.labelMd.copyWith(
                    color: AppColors.onSurfaceVariant,
                    fontFeatures: AppTypography.tabularNumbers,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildProfilesList() {
    final items =
        ref.watch(profilesStreamProvider).value ??
        const <FermentationProfileItem>[];
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: items.length,
      itemBuilder: (context, idx) {
        final p = items[idx];
        return Card(
          child: ListTile(
            leading: const Icon(Icons.thermostat, color: AppTheme.winePrimary),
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
  }

  Widget _buildParcelasList() {
    final parcelas =
        ref.watch(parcelasStreamProvider).value ?? const <ParcelaCatalogItem>[];
    if (parcelas.isEmpty) {
      return const Center(
        child: Text('No hay proveedores ni parcelas registradas.'),
      );
    }
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: parcelas.length,
      itemBuilder: (context, idx) {
        final p = parcelas[idx];
        return Card(
          child: ListTile(
            leading: const Icon(
              Icons.landscape_outlined,
              color: AppColors.tertiary,
            ),
            title: Text(
              '${p.codigoParcela} • ${p.variedadPrincipal}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text('${p.nombreProveedor}\n${p.ubicacionVinedo}'),
            isThreeLine: true,
          ),
        );
      },
    );
  }

  Widget _buildUsersList(String? currentUserId) {
    final users =
        ref.watch(usersStreamProvider).value ?? const <ManagedUserItem>[];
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
                  ? AppColors.primaryFixed
                  : AppColors.surfaceContainerHigh,
              child: Icon(
                u.rol == 'ENOLOGO_JEFE'
                    ? Icons.verified_user
                    : Icons.engineering,
                color: isActive
                    ? AppColors.primary
                    : AppColors.onSurfaceVariant,
              ),
            ),
            title: Text(
              '${u.nombre} ${u.apellido}',
              style: AppTypography.labelLg,
            ),
            subtitle: Text(
              '${u.correo}\n${u.rol} • ${u.estado}',
              style: AppTypography.bodySm.copyWith(
                color: AppColors.onSurfaceVariant,
              ),
            ),
            isThreeLine: true,
            trailing: isSelf
                ? const StatusChip(
                    label: 'Actual',
                    tone: StatusTone.primary,
                    compact: true,
                  )
                : IconButton(
                    tooltip: isActive
                        ? 'Desactivar usuario'
                        : 'Reactivar usuario',
                    onPressed: () => _toggleUserStatus(u),
                    icon: Icon(
                      isActive
                          ? Icons.person_off_outlined
                          : Icons.person_add_alt_1_outlined,
                      color: isActive
                          ? AppColors.statusCritical
                          : AppColors.statusOk,
                    ),
                  ),
          ),
        );
      },
    );
  }
}
