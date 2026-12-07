import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const IngeFibraSurApp());
}

// ============================================================================
// BASE DE DATOS OPERATIVA EN MEMORIA (ESTADO COMPARTIDO REACTIVO)
// ============================================================================
class AlmacenState {
  static double mermaMaxPermitida = 5.0;
  static double metrajeMinBobina = 150.0;
  static int correlativoVale = 1195;
  static int correlativoLiq = 890;
  static int correlativoOC = 149;

  static final List usuarios = [
    {'user': 'jramos', 'pass': '1234', 'nombre': 'Jorge Ramos', 'rol': 'Almacenero Técnico', 'activo': true},
    {'user': 'mtorres', 'pass': '1234', 'nombre': 'María Torres', 'rol': 'Liquidador de Obra', 'activo': true},
    {'user': 'ccastro', 'pass': '1234', 'nombre': 'Carlos Castro', 'rol': 'Encargado de Compras', 'activo': true},
    {'user': 'admin', 'pass': '1234', 'nombre': 'Rosa Medina', 'rol': 'Administrador', 'activo': true},
  ];

  static final List materiales = [
    {'sku': 'CAB-DRP-1F', 'nombre': 'Cable Drop 1 fibra G.657A', 'categoria': 'Cables', 'control': 'Metraje', 'unidad': 'm', 'stock': 8450.0, 'minimo': 2000.0},
    {'sku': 'CAB-ADSS-24', 'nombre': 'Cable ADSS 24 fibras', 'categoria': 'Cables', 'control': 'Metraje', 'unidad': 'm', 'stock': 3120.0, 'minimo': 1500.0},
    {'sku': 'ONT-HG8145', 'nombre': 'ONT Huawei HG8145X6', 'categoria': 'Equipos activos', 'control': 'Serializado', 'unidad': 'und', 'stock': 64.0, 'minimo': 40.0},
    {'sku': 'RTR-DB-AX3', 'nombre': 'Router dual-band AX3000', 'categoria': 'Equipos activos', 'control': 'Serializado', 'unidad': 'und', 'stock': 18.0, 'minimo': 25.0},
    {'sku': 'CON-SCAPC', 'nombre': 'Conector mecánico SC/APC', 'categoria': 'Insumos', 'control': 'Unitario', 'unidad': 'und', 'stock': 140.0, 'minimo': 300.0},
    {'sku': 'TEN-DROP', 'nombre': 'Tensor para cable Drop', 'categoria': 'Insumos', 'control': 'Unitario', 'unidad': 'und', 'stock': 420.0, 'minimo': 200.0},
    {'sku': 'FLE-ACE-19', 'nombre': 'Fleje de acero 19 mm', 'categoria': 'Insumos', 'control': 'Unitario', 'unidad': 'rollo', 'stock': 9.0, 'minimo': 10.0},
    {'sku': 'MAN-EMP-48', 'nombre': 'Manga de empalme 48 hilos', 'categoria': 'Insumos', 'control': 'Unitario', 'unidad': 'und', 'stock': 22.0, 'minimo': 8.0},
  ];

  static final List bobinas = [
    {'codigo': 'BOB-DRP-0231', 'sku': 'CAB-DRP-1F', 'material': 'Cable Drop 1F', 'lote': 'FA-2610-A', 'saldo': 620.0, 'estado': 'Disponible'},
    {'codigo': 'BOB-DRP-0240', 'sku': 'CAB-DRP-1F', 'material': 'Cable Drop 1F', 'lote': 'FA-2611-B', 'saldo': 1000.0, 'estado': 'Disponible'},
    {'codigo': 'BOB-DRP-0198', 'sku': 'CAB-DRP-1F', 'material': 'Cable Drop 1F', 'lote': 'FA-2609-A', 'saldo': 95.0, 'estado': 'En uso parcial'},
    {'codigo': 'BOB-DRP-0203', 'sku': 'CAB-DRP-1F', 'material': 'Cable Drop 1F', 'lote': 'FA-2609-A', 'saldo': 40.0, 'estado': 'Para baja'},
  ];

  static final List equipos = [
    {'serie': '48575443A1B2C3D4', 'mac': 'A4:7B:2C:0F:3C:D4', 'modelo': 'ONT Huawei HG8145X6', 'lote': 'FA-2611-B', 'estado': 'En almacén', 'cuadrilla': '—'},
    {'serie': '48575443A1B2C9F1', 'mac': 'A4:7B:2C:0F:9F:F1', 'modelo': 'ONT Huawei HG8145X6', 'lote': 'FA-2610-A', 'estado': 'Asignado CUA-03', 'cuadrilla': 'CUA-03'},
    {'serie': '48575443A1B2D001', 'mac': 'A4:7B:2C:10:00:01', 'modelo': 'ONT Huawei HG8145X6', 'lote': 'FA-2611-B', 'estado': 'En almacén', 'cuadrilla': '—'},
    {'serie': '48575443A1B2D002', 'mac': 'A4:7B:2C:10:00:02', 'modelo': 'ONT Huawei HG8145X6', 'lote': 'FA-2611-B', 'estado': 'En almacén', 'cuadrilla': '—'},
  ];

  static final List valesActivos = [
    {
      'codigo': 'VD-2026-01192',
      'cuadrilla': 'CUA-07 · Luis Quispe',
      'bobina': 'BOB-DRP-0231',
      'metros': 300.0,
      'ont': '48575443A1B2C9F1',
      'estado': 'Activo',
    },
  ];

  static final List kardex = [
    {'fecha': '01/12 09:10', 'tipo': 'Ingreso', 'doc': 'OC-2026-0139', 'detalle': 'BOB-DRP-0231', 'entrada': '1000 m', 'salida': '', 'usuario': 'ccastro'},
    {'fecha': '02/12 08:05', 'tipo': 'Despacho', 'doc': 'VD-2026-01180', 'detalle': 'BOB-DRP-0231 (CUA-02)', 'entrada': '', 'salida': '380 m', 'usuario': 'jramos'},
    {'fecha': '03/12 17:30', 'tipo': 'Merma', 'doc': 'LQ-2026-0881', 'detalle': 'BOB-DRP-0198 (CUA-03)', 'entrada': '', 'salida': '160 m', 'usuario': 'mtorres'},
  ];

  static final List estadisticasCuadrillas = [
    {'cod': 'CUA-02', 'ordenes': 118, 'instalado': 2640.0, 'merma': 96.0},
    {'cod': 'CUA-03', 'ordenes': 97, 'instalado': 2210.0, 'merma': 142.0},
    {'cod': 'CUA-07', 'ordenes': 88, 'instalado': 1980.0, 'merma': 84.0},
    {'cod': 'CUA-05', 'ordenes': 71, 'instalado': 1520.0, 'merma': 77.0},
  ];

  static final List ordenesIspLiquidadas = ['ISP-884490', 'ISP-884501'];

  static String horaActual() {
    final now = DateTime.now();
    final d = now.day.toString().padLeft(2, '0');
    final m = now.month.toString().padLeft(2, '0');
    final h = now.hour.toString().padLeft(2, '0');
    final min = now.minute.toString().padLeft(2, '0');
    return '$d/$m $h:$min';
  }
}

class IngeFibraSurApp extends StatelessWidget {
  const IngeFibraSurApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Conexiones dunas del sol sac. - Almacén Técnico FTTH',
      theme: ThemeData(
        colorSchemeSeed: const Color(0xFF0F3460),
        scaffoldBackgroundColor: const Color(0xFFF3F6FA),
        useMaterial3: true,
      ),
      home: const LoginScreen(),
    );
  }
}

// ============================================================================
// PANTALLA DE LOGIN CON CONTROL RBAC
// ============================================================================
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _userCtrl = TextEditingController(text: 'jramos');
  final _passCtrl = TextEditingController(text: '1234');
  String _error = '';

  void _ingresar() {
    final u = _userCtrl.text.trim().toLowerCase();
    final p = _passCtrl.text.trim();
    final encontrado = AlmacenState.usuarios.where((item) => item['user'] == u && item['pass'] == p);

    if (encontrado.isEmpty) {
      setState(() => _error = 'Usuario o contraseña incorrectos.');
      return;
    }
    if (encontrado.first['activo'] != true) {
      setState(() => _error = 'Usuario desactivado por el Administrador.');
      return;
    }
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => MainLayoutScreen(usuario: encontrado.first)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color(0xFF0A2647), Color(0xFF144272), Color(0xFF205295)]),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Container(
              width: 410,
              padding: const EdgeInsets.all(32),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14), boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 20, offset: Offset(0, 10))]),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.settings_input_antenna, size: 42, color: Color(0xFF1967D2)),
                  const SizedBox(height: 8),
                  const Text('Conexiones dunas del sol sac.', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF0A2647))),
                  const Text('Sistema de Almacén Técnico FTTH', style: TextStyle(fontSize: 13, color: Colors.black54)),
                  const SizedBox(height: 24),
                  TextField(controller: _userCtrl, decoration: const InputDecoration(labelText: 'USUARIO', prefixIcon: Icon(Icons.person_outline), border: OutlineInputBorder(), isDense: true)),
                  const SizedBox(height: 16),
                  TextField(controller: _passCtrl, obscureText: true, onSubmitted: (_) => _ingresar(), decoration: const InputDecoration(labelText: 'CONTRASEÑA', prefixIcon: Icon(Icons.lock_outline), border: OutlineInputBorder(), isDense: true)),
                  if (_error.isNotEmpty) Padding(padding: const EdgeInsets.only(top: 12), child: Text(_error, style: const TextStyle(color: Colors.red, fontSize: 12.5))),
                  const SizedBox(height: 18),
                  SizedBox(
                    width: double.infinity,
                    height: 44,
                    child: FilledButton(style: FilledButton.styleFrom(backgroundColor: const Color(0xFF1967D2)), onPressed: _ingresar, child: const Text('INGRESAR AL SISTEMA', style: TextStyle(fontWeight: FontWeight.bold))),
                  ),
                  const Divider(height: 28),
                  const Text('Accesos rápidos (clave 1234):', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.black54)),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    alignment: WrapAlignment.center,
                    children: ['jramos', 'mtorres', 'ccastro', 'admin']
                        .map((u) => ActionChip(
                              label: Text(u, style: const TextStyle(fontSize: 11)),
                              onPressed: () {
                                _userCtrl.text = u;
                                _passCtrl.text = '1234';
                              },
                            ))
                        .toList(),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ============================================================================
// LAYOUT PRINCIPAL CON NAVEGACIÓN LATERAL Y TOPBAR
// ============================================================================
class MainLayoutScreen extends StatefulWidget {
  final Map<String, dynamic> usuario;
  const MainLayoutScreen({super.key, required this.usuario});
  @override
  State<MainLayoutScreen> createState() => _MainLayoutScreenState();
}

class _MainLayoutScreenState extends State<MainLayoutScreen> {
  int _idx = 0;

  final List _menus = [
    {'t': 'Inicio / Dashboard', 'i': Icons.dashboard_outlined},
    {'t': 'Catálogo de materiales', 'i': Icons.category_outlined},
    {'t': 'Despacho a cuadrillas', 'i': Icons.local_shipping_outlined},
    {'t': 'Liquidación de órdenes', 'i': Icons.assignment_turned_in_outlined},
    {'t': 'Inventario / Kardex', 'i': Icons.inventory_2_outlined},
    {'t': 'Lotes / Bobinas / Series', 'i': Icons.qr_code_scanner},
    {'t': 'Compras a proveedor', 'i': Icons.shopping_cart_outlined},
    {'t': 'Reportes de merma', 'i': Icons.bar_chart_outlined},
    {'t': 'Usuarios y parámetros', 'i': Icons.admin_panel_settings_outlined},
  ];

  @override
  Widget build(BuildContext context) {
    final bool wide = MediaQuery.of(context).size.width > 900;
    return Scaffold(
      appBar: wide ? null : AppBar(backgroundColor: const Color(0xFF0F294A), foregroundColor: Colors.white, title: Text(_menus[_idx]['t'])),
      drawer: wide ? null : Drawer(child: _sidebar()),
      body: Row(
        children: [
          if (wide) SizedBox(width: 235, child: _sidebar()),
          Expanded(
            child: Column(
              children: [
                Container(
                  height: 58,
                  padding: const EdgeInsets.symmetric(horizontal: 22),
                  decoration: const BoxDecoration(color: Colors.white, border: Border(bottom: BorderSide(color: Color(0xFFE0E6ED)))),
                  child: Row(
                    children: [
                      Expanded(child: Text(_menus[_idx]['t'], style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF0F294A)), overflow: TextOverflow.ellipsis)),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(color: const Color(0xFFEAF0F8), borderRadius: BorderRadius.circular(20)),
                        child: Text('${widget.usuario['nombre']} · ${widget.usuario['rol']}', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Color(0xFF0F294A))),
                      ),
                      const SizedBox(width: 10),
                      TextButton.icon(
                        onPressed: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const LoginScreen())),
                        icon: const Icon(Icons.logout, size: 16),
                        label: const Text('Salir'),
                      ),
                    ],
                  ),
                ),
                Expanded(child: SingleChildScrollView(padding: const EdgeInsets.all(20), child: _paginaActual())),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _sidebar() {
    return Container(
      color: const Color(0xFF0F294A),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('IngeFibra Sur', style: TextStyle(color: Colors.white, fontSize: 19, fontWeight: FontWeight.bold)),
                Text('Almacén Técnico FTTH', style: TextStyle(color: Colors.white60, fontSize: 12)),
              ],
            ),
          ),
          const Divider(color: Colors.white12, height: 1),
          Expanded(
            child: ListView.builder(
              itemCount: _menus.length,
              itemBuilder: (ctx, i) {
                final active = _idx == i;
                return Container(
                  color: active ? const Color(0xFF1D63B8) : Colors.transparent,
                  child: ListTile(
                    dense: true,
                    leading: Icon(_menus[i]['i'], color: active ? Colors.white : Colors.white70, size: 19),
                    title: Text(_menus[i]['t'], style: TextStyle(color: active ? Colors.white : Colors.white70, fontWeight: active ? FontWeight.w600 : FontWeight.normal, fontSize: 13.5)),
                    onTap: () {
                      setState(() => _idx = i);
                      if (MediaQuery.of(context).size.width <= 900) Navigator.pop(context);
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _paginaActual() {
    final String rol = widget.usuario['rol'];
    bool permitido = rol == 'Administrador' || _idx == 0 || _idx == 1 || _idx == 4 ||
        ((_idx == 2 || _idx == 5) && rol == 'Almacenero Técnico') ||
        ((_idx == 3 || _idx == 7) && (rol == 'Liquidador de Obra' || rol == 'Supervisor de Planta')) ||
        (_idx == 6 && rol == 'Encargado de Compras');

    if (!permitido) {
      return _card(
        'ACCESO RESTRINGIDO — CONTROL DE ROLES RBAC (RNF-03)',
        Text('El perfil "$rol" no tiene permisos para operar en "${_menus[_idx]['t']}".', style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
      );
    }
    switch (_idx) {
      
      case 0:
        return DashboardOperativoView(onIr: (i) => setState(() => _idx = i));
      case 1:
        return const CatalogoView();
      case 2:
        return DespachoOperativoView(user: widget.usuario['user'], onActualizar: () => setState(() {}));
      case 3:
        return LiquidacionOperativaView(user: widget.usuario['user'], onActualizar: () => setState(() {}));
      case 4:
        return const KardexView();
      case 5:
        return LotesBobinasSeriesOperativoView(user: widget.usuario['user'], onActualizar: () => setState(() {}));
      case 6:
        return ComprasOperativoView(user: widget.usuario['user'], onActualizar: () => setState(() {}));
      case 7:
        return const ReportesOperativosView();
      case 8:
        return UsuariosParametrosOperativoView(rol: widget.usuario['rol'], onActualizar: () => setState(() {}));
      default:
        return const SizedBox();
    }
  }
}

// ============================================================================
// 0. DASHBOARD DINÁMICO EN TIEMPO REAL
// ============================================================================
class DashboardOperativoView extends StatelessWidget {
  final Function(int) onIr;
  const DashboardOperativoView({super.key, required this.onIr});

  @override
  Widget build(BuildContext context) {
    final double totalMetros = AlmacenState.bobinas.fold(0.0, (sum, b) => sum + (b['saldo'] as double));
    final int ontLibres = AlmacenState.equipos.where((e) => e['estado'] == 'En almacén').length;
    final int valesAbiertos = AlmacenState.valesActivos.where((v) => v['estado'] == 'Activo').length;
    final int alertasStock = AlmacenState.materiales.where((m) => (m['stock'] as double) < (m['minimo'] as double)).length;
    final int alertasBobina = AlmacenState.bobinas.where((b) => (b['saldo'] as double) < AlmacenState.metrajeMinBobina).length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 16,
          runSpacing: 16,
          children: [
            _kpi('${totalMetros.toStringAsFixed(0)} m', 'Metraje total en bobinas', const Color(0xFF1967D2)),
            _kpi('$ontLibres und', 'Equipos ONT libres en almacén', const Color(0xFF2E7D32)),
            _kpi('$valesAbiertos', 'Vales activos en cuadrillas', const Color(0xFF0F294A)),
            _kpi('${alertasStock + alertasBobina}', 'Alertas (Stock mín. / < ${AlmacenState.metrajeMinBobina.toStringAsFixed(0)}m)', Colors.red.shade700),
          ],
        ),
        const SizedBox(height: 20),
        _card('FLUJO OPERATIVO INTEGRADO (CONECTADO AL KARDEX)', Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            FilledButton.icon(onPressed: () => onIr(6), icon: const Icon(Icons.add_shopping_cart), label: const Text('1. Registrar Compra (CU-05)')),
            FilledButton.icon(onPressed: () => onIr(5), icon: const Icon(Icons.qr_code_2), label: const Text('2. Alta Bobinas / Series (CU-02)')),
            FilledButton.icon(style: FilledButton.styleFrom(backgroundColor: const Color(0xFF2E7D32)), onPressed: () => onIr(2), icon: const Icon(Icons.local_shipping), label: const Text('3. Despachar Vale Digital (CU-03)')),
            FilledButton.tonalIcon(onPressed: () => onIr(3), icon: const Icon(Icons.assignment_turned_in), label: const Text('4. Liquidar Orden ISP (CU-04)')),
          ],
        )),
        const SizedBox(height: 16),
        _card('ÚLTIMOS MOVIMIENTOS REGISTRADOS EN KARDEX (RN-06)', SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: DataTable(
            headingRowColor: WidgetStateProperty.all(const Color(0xFFEAF0F8)),
            columns: const [DataColumn(label: Text('Fecha')), DataColumn(label: Text('Tipo')), DataColumn(label: Text('Documento')), DataColumn(label: Text('Detalle')), DataColumn(label: Text('Entrada')), DataColumn(label: Text('Salida')), DataColumn(label: Text('Usuario'))],
            rows: AlmacenState.kardex.take(5).map((k) => DataRow(cells: [
              DataCell(Text(k['fecha'])),
              DataCell(_badge(k['tipo'], k['tipo'] == 'Ingreso' || k['tipo'] == 'Devolución' ? Colors.green : Colors.blue)),
              DataCell(Text(k['doc'], style: const TextStyle(fontWeight: FontWeight.bold))),
              DataCell(Text(k['detalle'])),
              DataCell(Text(k['entrada'], style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold))),
              DataCell(Text(k['salida'], style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold))),
              DataCell(Text(k['usuario'])),
            ])).toList(),
          ),
        )),
      ],
    );
  }

  Widget _kpi(String val, String sub, Color color) {
    return Container(
      width: 235,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10), border: Border.all(color: const Color(0xFFDCE3EC))),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(val, style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: color)),
        const SizedBox(height: 4),
        Text(sub, style: const TextStyle(fontSize: 12.5, color: Colors.black54)),
      ]),
    );
  }
}

// ============================================================================
// 1. CATÁLOGO DE MATERIALES CON FILTRO Y STOCK REAL
// ============================================================================
class CatalogoView extends StatefulWidget {
  const CatalogoView({super.key});
  @override
  State<CatalogoView> createState() => _CatalogoViewState();
}

class _CatalogoViewState extends State<CatalogoView> {
  String _busqueda = '';
  String _cat = 'Todas';

  @override
  Widget build(BuildContext context) {
    final filtrados = AlmacenState.materiales.where((m) {
      final okText = m['sku'].toString().toLowerCase().contains(_busqueda.toLowerCase()) || m['nombre'].toString().toLowerCase().contains(_busqueda.toLowerCase());
      final okCat = _cat == 'Todas' || m['categoria'] == _cat;
      return okText && okCat;
    }).toList();

    return Column(
      children: [
        _card('FILTRAR CATÁLOGO FTTH', Row(children: [
          Expanded(flex: 2, child: TextField(onChanged: (v) => setState(() => _busqueda = v), decoration: const InputDecoration(labelText: 'Buscar SKU o nombre', prefixIcon: Icon(Icons.search), border: OutlineInputBorder(), isDense: true))),
          const SizedBox(width: 12),
          Expanded(
            child: DropdownButtonFormField<String>(
              value: _cat,
              decoration: const InputDecoration(labelText: 'Categoría', border: OutlineInputBorder(), isDense: true),
              items: ['Todas', 'Cables', 'Equipos activos', 'Insumos'].map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(),
              onChanged: (v) => setState(() => _cat = v!),
            ),
          ),
        ])),
        const SizedBox(height: 16),
        _card('EXISTENCIAS ACTUALES EN ALMACÉN', SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: DataTable(
            headingRowColor: WidgetStateProperty.all(const Color(0xFFEAF0F8)),
            columns: const [DataColumn(label: Text('SKU')), DataColumn(label: Text('Material')), DataColumn(label: Text('Categoría')), DataColumn(label: Text('Control')), DataColumn(label: Text('Stock Actual')), DataColumn(label: Text('Mínimo')), DataColumn(label: Text('Estado'))],
            rows: filtrados.map((m) {
              final double st = m['stock'] as double;
              final double mn = m['minimo'] as double;
              final bool bajo = st < mn;
              return DataRow(cells: [
                DataCell(Text(m['sku'], style: const TextStyle(fontWeight: FontWeight.bold))),
                DataCell(Text(m['nombre'])),
                DataCell(Text(m['categoria'])),
                DataCell(Text(m['control'])),
                DataCell(Text('${st.toStringAsFixed(0)} ${m['unidad']}', style: const TextStyle(fontWeight: FontWeight.bold))),
                DataCell(Text('${mn.toStringAsFixed(0)} ${m['unidad']}')),
                DataCell(_badge(bajo ? 'Bajo mínimo' : 'Normal', bajo ? Colors.red : Colors.green)),
              ]);
            }).toList(),
          ),
        )),
      ],
    );
  }
}

// ============================================================================
// 2. DESPACHO OPERATIVO A CUADRILLAS (DESCUENTA STOCK REAL Y GENERA VALE)
// ============================================================================
class DespachoOperativoView extends StatefulWidget {
  final String user;
  final VoidCallback onActualizar;
  const DespachoOperativoView({super.key, required this.user, required this.onActualizar});
  @override
  State<DespachoOperativoView> createState() => _DespachoOperativoViewState();
}

class _DespachoOperativoViewState extends State<DespachoOperativoView> {
  String _cuadrilla = 'CUA-07 · Luis Quispe';
  String? _bobinaSel;
  String? _ontSel;
  final _metrosCtrl = TextEditingController(text: '250');

  @override
  void initState() {
    super.initState();
    final bDisp = AlmacenState.bobinas.where((b) => (b['saldo'] as double) > 0);
    if (bDisp.isNotEmpty) _bobinaSel = bDisp.first['codigo'];
    if (AlmacenState.equipos.isNotEmpty) _ontSel = AlmacenState.equipos.first['serie'];
  }

  void _emitirValeReal() {
    final double metros = double.tryParse(_metrosCtrl.text) ?? 0;
    if (_bobinaSel == null || metros <= 0) {
      _alerta('Seleccione una bobina e ingrese un metraje válido (> 0).', Colors.red);
      return;
    }

    final bobina = AlmacenState.bobinas.firstWhere((b) => b['codigo'] == _bobinaSel);
    if (metros > (bobina['saldo'] as double)) {
      _alerta('RN-01: La bobina $_bobinaSel solo tiene ${bobina['saldo']} m disponibles.', Colors.red);
      return;
    }

    Map<String, dynamic>? equipo;
    if (_ontSel != null && _ontSel != 'NINGUNO') {
      equipo = AlmacenState.equipos.firstWhere((e) => e['serie'] == _ontSel);
      if (equipo!['estado'] != 'En almacén') {
        _alerta('RN-03: La serie ${equipo['serie']} no está libre (${equipo['estado']}).', Colors.red);
        return;
      }
    }

    setState(() {
      bobina['saldo'] = (bobina['saldo'] as double) - metros;
      if ((bobina['saldo'] as double) < AlmacenState.metrajeMinBobina) {
        bobina['estado'] = 'En uso parcial (<150m)';
      }

      final matCable = AlmacenState.materiales.firstWhere((m) => m['sku'] == 'CAB-DRP-1F');
      matCable['stock'] = ((matCable['stock'] as double) - metros).clamp(0.0, 999999.0);

      String serieAsignada = '—';
      if (equipo != null) {
        equipo['estado'] = 'Asignado ${_cuadrilla.split(' ').first}';
        equipo['cuadrilla'] = _cuadrilla.split(' ').first;
        serieAsignada = equipo['serie'];
        final matOnt = AlmacenState.materiales.firstWhere((m) => m['sku'] == 'ONT-HG8145');
        matOnt['stock'] = ((matOnt['stock'] as double) - 1).clamp(0.0, 99999.0);
      }

      AlmacenState.correlativoVale++;
      final codVale = 'VD-2026-0${AlmacenState.correlativoVale}';
      AlmacenState.valesActivos.insert(0, {
        'codigo': codVale,
        'cuadrilla': _cuadrilla,
        'bobina': _bobinaSel,
        'metros': metros,
        'ont': serieAsignada,
        'estado': 'Activo',
      });

      AlmacenState.kardex.insert(0, {
        'fecha': AlmacenState.horaActual(),
        'tipo': 'Despacho',
        'doc': codVale,
        'detalle': '$_bobinaSel · ONT: $serieAsignada (${_cuadrilla.split(' ').first})',
        'entrada': '',
        'salida': '${metros.toStringAsFixed(0)} m',
        'usuario': widget.user,
      });
    });

    widget.onActualizar();
    _alerta('Vale Digital emitido con éxito. Descontado de inventario y Kardex.', Colors.green);
  }

  void _alerta(String msg, Color col) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(backgroundColor: col, content: Text(msg)));
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _card('GENERAR NUEVO VALE DIGITAL DE DESPACHO (CU-03)', Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Wrap(
              spacing: 14,
              runSpacing: 14,
              children: [
                SizedBox(
                  width: 240,
                  child: DropdownButtonFormField<String>(
                    value: _cuadrilla,
                    decoration: const InputDecoration(labelText: 'Cuadrilla destino', border: OutlineInputBorder(), isDense: true),
                    items: ['CUA-07 · Luis Quispe', 'CUA-03 · Ana Rojas', 'CUA-02 · Marco Silva', 'CUA-05 · Pedro Díaz']
                        .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                        .toList(),
                    onChanged: (v) => setState(() => _cuadrilla = v!),
                  ),
                ),
                SizedBox(
                  width: 260,
                  child: DropdownButtonFormField<String>(
                    value: _bobinaSel,
                    decoration: const InputDecoration(labelText: 'Bobina a despachar', border: OutlineInputBorder(), isDense: true),
                    items: AlmacenState.bobinas
                        .map((b) => DropdownMenuItem<String>(
                              value: b['codigo'],
                              child: Text('${b['codigo']} (Saldo: ${b['saldo']} m)'),
                            ))
                        .toList(),
                    onChanged: (v) => setState(() => _bobinaSel = v),
                  ),
                ),
                SizedBox(
                  width: 150,
                  child: TextField(controller: _metrosCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Metros a entregar', border: OutlineInputBorder(), isDense: true)),
                ),
                SizedBox(
                  width: 290,
                  child: DropdownButtonFormField<String>(
                    value: _ontSel,
                    decoration: const InputDecoration(labelText: 'Serie ONT (Valida RN-03)', border: OutlineInputBorder(), isDense: true),
                    items: [
                      const DropdownMenuItem(value: 'NINGUNO', child: Text('Sin equipo ONT')),
                      ...AlmacenState.equipos.map((e) => DropdownMenuItem<String>(
                            value: e['serie'],
                            child: Text('${e['serie']} (${e['estado']})', overflow: TextOverflow.ellipsis, style: TextStyle(color: e['estado'] == 'En almacén' ? Colors.black : Colors.red, fontSize: 12.5)),
                          )),
                    ],
                    onChanged: (v) => setState(() => _ontSel = v),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Align(
              alignment: Alignment.centerRight,
              child: FilledButton.icon(
                style: FilledButton.styleFrom(backgroundColor: const Color(0xFF2E7D32)),
                onPressed: _emitirValeReal,
                icon: const Icon(Icons.check_circle_outline),
                label: const Text('Emitir Vale Digital y Descontar Stock'),
              ),
            ),
          ],
        )),
        const SizedBox(height: 16),
        _card('HISTORIAL DE VALES EMITIDOS A CUADRILLAS', SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: DataTable(
            headingRowColor: WidgetStateProperty.all(const Color(0xFFEAF0F8)),
            columns: const [DataColumn(label: Text('Vale')), DataColumn(label: Text('Cuadrilla')), DataColumn(label: Text('Bobina')), DataColumn(label: Text('Metros')), DataColumn(label: Text('ONT Asignada')), DataColumn(label: Text('Estado'))],
            rows: AlmacenState.valesActivos.map((v) => DataRow(cells: [
              DataCell(Text(v['codigo'], style: const TextStyle(fontWeight: FontWeight.bold))),
              DataCell(Text(v['cuadrilla'])),
              DataCell(Text(v['bobina'])),
              DataCell(Text('${v['metros']} m')),
              DataCell(Text(v['ont'])),
              DataCell(_badge(v['estado'], v['estado'] == 'Activo' ? Colors.orange : Colors.green)),
            ])).toList(),
          ),
        )),
      ],
    );
  }
}

// ============================================================================
// 3. LIQUIDACIÓN OPERATIVA DE ÓRDENES ISP (DEVUELVE SOBRANTE Y CIERRA VALE)
// ============================================================================
class LiquidacionOperativaView extends StatefulWidget {
  final String user;
  final VoidCallback onActualizar;
  const LiquidacionOperativaView({super.key, required this.user, required this.onActualizar});
  @override
  State<LiquidacionOperativaView> createState() => _LiquidacionOperativaViewState();
}

class _LiquidacionOperativaViewState extends State<LiquidacionOperativaView> {
  String? _valeSel;
  final _ordenIspCtrl = TextEditingController(text: 'ISP-884512');
  final _usadoCtrl = TextEditingController(text: '210');
  final _mermaCtrl = TextEditingController(text: '10');
  final _justCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    final activos = AlmacenState.valesActivos.where((v) => v['estado'] == 'Activo');
    if (activos.isNotEmpty) _valeSel = activos.first['codigo'];
  }

  void _procesarLiquidacion() {
    if (_valeSel == null) {
      _msg('No hay vales activos seleccionados para liquidar.', Colors.red);
      return;
    }
    final orden = _ordenIspCtrl.text.trim().toUpperCase();
    if (orden.isEmpty || AlmacenState.ordenesIspLiquidadas.contains(orden)) {
      _msg('RN-07: Ingrese una Orden ISP válida y no liquidada previamente.', Colors.red);
      return;
    }

    final vale = AlmacenState.valesActivos.firstWhere((v) => v['codigo'] == _valeSel);
    final double entregado = vale['metros'] as double;
    final double usado = double.tryParse(_usadoCtrl.text) ?? 0;
    final double merma = double.tryParse(_mermaCtrl.text) ?? 0;

    if ((usado + merma) > entregado) {
      _msg('RN-01: Usado + Merma (${usado + merma} m) supera lo entregado ($entregado m).', Colors.red);
      return;
    }

    final double pct = (usado + merma) <= 0 ? 0 : (merma / (usado + merma)) * 100;
    final bool excede = pct > AlmacenState.mermaMaxPermitida;
    if (excede && _justCtrl.text.trim().isEmpty) {
      _msg('RN-04: La merma (${pct.toStringAsFixed(1)}%) supera el ${AlmacenState.mermaMaxPermitida}%. Ingrese justificación.', Colors.orange);
      return;
    }

    final double devuelve = entregado - usado - merma;

    setState(() {
      if (devuelve > 0) {
        final bobina = AlmacenState.bobinas.firstWhere((b) => b['codigo'] == vale['bobina']);
        bobina['saldo'] = (bobina['saldo'] as double) + devuelve;
        final mat = AlmacenState.materiales.firstWhere((m) => m['sku'] == 'CAB-DRP-1F');
        mat['stock'] = (mat['stock'] as double) + devuelve;
      }

      if (vale['ont'] != '—') {
        final eq = AlmacenState.equipos.where((e) => e['serie'] == vale['ont']);
        if (eq.isNotEmpty) eq.first['estado'] = 'Instalado ($orden)';
      }

      vale['estado'] = excede ? 'Pendiente Aprob.' : 'Liquidado';
      AlmacenState.ordenesIspLiquidadas.add(orden);
      AlmacenState.correlativoLiq++;
      final docLiq = 'LQ-2026-0${AlmacenState.correlativoLiq}';

      if (devuelve > 0) {
        AlmacenState.kardex.insert(0, {
          'fecha': AlmacenState.horaActual(),
          'tipo': 'Devolución',
          'doc': docLiq,
          'detalle': '${vale['bobina']} sobrante de $orden',
          'entrada': '${devuelve.toStringAsFixed(0)} m',
          'salida': '',
          'usuario': widget.user,
        });
      }

      final codCua = vale['cuadrilla'].toString().split(' ').first;
      final est = AlmacenState.estadisticasCuadrillas.where((c) => c['cod'] == codCua);
      if (est.isNotEmpty) {
        est.first['ordenes'] = (est.first['ordenes'] as int) + 1;
        est.first['instalado'] = (est.first['instalado'] as double) + usado;
        est.first['merma'] = (est.first['merma'] as double) + merma;
      }

      final siguientes = AlmacenState.valesActivos.where((v) => v['estado'] == 'Activo');
      _valeSel = siguientes.isNotEmpty ? siguientes.first['codigo'] : null;
    });

    widget.onActualizar();
    _msg('Orden $orden liquidada. Se reingresaron ${devuelve.toStringAsFixed(0)} m a la bobina.', Colors.green);
  }

  void _msg(String t, Color c) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(backgroundColor: c, content: Text(t)));
  }

  @override
  Widget build(BuildContext context) {
    final activos = AlmacenState.valesActivos.where((v) => v['estado'] == 'Activo').toList();
    if (activos.isEmpty) {
      return _card('LIQUIDACIÓN DE ÓRDENES (CU-04)', const Text('No hay vales pendientes de liquidación. Emite un nuevo vale en "Despacho a cuadrillas".'));
    }

    final valeActual = activos.firstWhere((v) => v['codigo'] == _valeSel, orElse: () => activos.first);
    final double entregado = valeActual['metros'] as double;
    final double usado = double.tryParse(_usadoCtrl.text) ?? 0;
    final double merma = double.tryParse(_mermaCtrl.text) ?? 0;
    final double devuelve = (entregado - usado - merma).clamp(0.0, entregado);
    final double pct = (usado + merma) <= 0 ? 0 : (merma / (usado + merma)) * 100;
    final bool excede = pct > AlmacenState.mermaMaxPermitida;

    return _card('LIQUIDAR VALE ACTIVO Y RETORNAR SOBRANTE A ALMACÉN', Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          spacing: 14,
          runSpacing: 14,
          children: [
            SizedBox(
              width: 280,
              child: DropdownButtonFormField<String>(
                value: valeActual['codigo'],
                decoration: const InputDecoration(labelText: 'Vale Activo a Liquidar', border: OutlineInputBorder(), isDense: true),
                items: activos.map((v) => DropdownMenuItem<String>(value: v['codigo'], child: Text('${v['codigo']} · ${v['cuadrilla']} (${v['metros']}m)', overflow: TextOverflow.ellipsis))).toList(),
                onChanged: (v) => setState(() => _valeSel = v),
              ),
            ),
            SizedBox(width: 170, child: TextField(controller: _ordenIspCtrl, decoration: const InputDecoration(labelText: 'Código Orden ISP', border: OutlineInputBorder(), isDense: true))),
            SizedBox(width: 140, child: TextField(controller: _usadoCtrl, keyboardType: TextInputType.number, onChanged: (_) => setState(() {}), decoration: const InputDecoration(labelText: 'Usado (m)', border: OutlineInputBorder(), isDense: true))),
            SizedBox(width: 140, child: TextField(controller: _mermaCtrl, keyboardType: TextInputType.number, onChanged: (_) => setState(() {}), decoration: const InputDecoration(labelText: 'Merma (m)', border: OutlineInputBorder(), isDense: true))),
          ],
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(color: excede ? Colors.red.shade50 : Colors.green.shade50, borderRadius: BorderRadius.circular(8)),
          child: Text(
            'Entregado: ${entregado.toStringAsFixed(0)} m  |  Devolución a bobina: ${devuelve.toStringAsFixed(0)} m  |  Merma: ${pct.toStringAsFixed(1)}% (Máx. ${AlmacenState.mermaMaxPermitida.toStringAsFixed(0)}%)',
            style: TextStyle(fontWeight: FontWeight.bold, color: excede ? Colors.red.shade900 : Colors.green.shade900),
          ),
        ),
        if (excede) ...[
          const SizedBox(height: 12),
          TextField(controller: _justCtrl, decoration: const InputDecoration(labelText: 'JUSTIFICACIÓN OBLIGATORIA POR EXCESO DE MERMA (RN-04)', border: OutlineInputBorder())),
        ],
        const SizedBox(height: 16),
        Align(
          alignment: Alignment.centerRight,
          child: FilledButton.icon(onPressed: _procesarLiquidacion, icon: const Icon(Icons.task_alt), label: Text(excede ? 'Enviar a Aprobación' : 'Confirmar Liquidación')),
        ),
      ],
    ));
  }
}

// ============================================================================
// 4. KARDEX AUDITABLE COMPLETO
// ============================================================================
class KardexView extends StatelessWidget {
  const KardexView({super.key});
  @override
  Widget build(BuildContext context) {
    return _card('KARDEX HISTÓRICO DE MOVIMIENTOS (RN-06)', SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        headingRowColor: WidgetStateProperty.all(const Color(0xFFEAF0F8)),
        columns: const [DataColumn(label: Text('Fecha')), DataColumn(label: Text('Tipo')), DataColumn(label: Text('Documento')), DataColumn(label: Text('Detalle / Bobina / Serie')), DataColumn(label: Text('Entrada')), DataColumn(label: Text('Salida')), DataColumn(label: Text('Usuario'))],
        rows: AlmacenState.kardex.map((k) => DataRow(cells: [
          DataCell(Text(k['fecha'])),
          DataCell(_badge(k['tipo'], k['tipo'] == 'Ingreso' || k['tipo'] == 'Devolución' ? Colors.green : Colors.blue)),
          DataCell(Text(k['doc'], style: const TextStyle(fontWeight: FontWeight.bold))),
          DataCell(Text(k['detalle'])),
          DataCell(Text(k['entrada'], style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold))),
          DataCell(Text(k['salida'], style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold))),
          DataCell(Text(k['usuario'])),
        ])).toList(),
      ),
    ));
  }
}

// ============================================================================
// 5. ALTA DE BOBINAS, SERIES ONT Y ALERTAS < 150M (CU-02, RN-02, RN-05)
// ============================================================================
class LotesBobinasSeriesOperativoView extends StatefulWidget {
  final String user;
  final VoidCallback onActualizar;
  const LotesBobinasSeriesOperativoView({super.key, required this.user, required this.onActualizar});
  @override
  State<LotesBobinasSeriesOperativoView> createState() => _LotesBobinasSeriesOperativoViewState();
}

class _LotesBobinasSeriesOperativoViewState extends State<LotesBobinasSeriesOperativoView> {
  final _snCtrl = TextEditingController();
  final _macCtrl = TextEditingController(text: 'A4:7B:2C:10:88:11');
  final _bobinaCtrl = TextEditingController(text: 'BOB-DRP-0255');
  final _metrosBobCtrl = TextEditingController(text: '1000');

  void _registrarSerie() {
    final sn = _snCtrl.text.trim().toUpperCase();
    if (sn.isEmpty) return;
    if (AlmacenState.equipos.any((e) => e['serie'] == sn)) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(backgroundColor: Colors.red, content: Text('RN-02: La serie $sn ya existe (Duplicada).')));
      return;
    }
    setState(() {
      AlmacenState.equipos.insert(0, {'serie': sn, 'mac': _macCtrl.text.trim(), 'modelo': 'ONT Huawei HG8145X6', 'lote': 'FA-2612-A', 'estado': 'En almacén', 'cuadrilla': '—'});
      final mat = AlmacenState.materiales.firstWhere((m) => m['sku'] == 'ONT-HG8145');
      mat['stock'] = (mat['stock'] as double) + 1;
      AlmacenState.kardex.insert(0, {'fecha': AlmacenState.horaActual(), 'tipo': 'Ingreso', 'doc': 'ALTA-ONT', 'detalle': 'Serie $sn', 'entrada': '1 und', 'salida': '', 'usuario': widget.user});
      _snCtrl.clear();
    });
    widget.onActualizar();
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(backgroundColor: Colors.green, content: Text('Serie $sn registrada en almacén.')));
  }

  void _registrarBobina() {
    final cod = _bobinaCtrl.text.trim().toUpperCase();
    final mts = double.tryParse(_metrosBobCtrl.text) ?? 0;
    if (cod.isEmpty || mts <= 0) return;
    if (AlmacenState.bobinas.any((b) => b['codigo'] == cod)) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(backgroundColor: Colors.red, content: Text('Ese código de bobina ya existe.')));
      return;
    }
    setState(() {
      AlmacenState.bobinas.insert(0, {'codigo': cod, 'sku': 'CAB-DRP-1F', 'material': 'Cable Drop 1F', 'lote': 'FA-2612-A', 'saldo': mts, 'estado': 'Disponible'});
      final mat = AlmacenState.materiales.firstWhere((m) => m['sku'] == 'CAB-DRP-1F');
      mat['stock'] = (mat['stock'] as double) + mts;
      AlmacenState.kardex.insert(0, {'fecha': AlmacenState.horaActual(), 'tipo': 'Ingreso', 'doc': 'ALTA-BOB', 'detalle': cod, 'entrada': '${mts.toStringAsFixed(0)} m', 'salida': '', 'usuario': widget.user});
    });
    widget.onActualizar();
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(backgroundColor: Colors.green, content: Text('Bobina $cod agregada con ${mts.toStringAsFixed(0)} m.')));
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _card('REGISTRAR NUEVA SERIE ONT (VALIDA DUPLICIDAD RN-02)', Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            SizedBox(width: 240, child: TextField(controller: _snCtrl, decoration: const InputDecoration(labelText: 'Serie SN (Prueba: 48575443A1B2C3D4)', border: OutlineInputBorder(), isDense: true))),
            SizedBox(width: 180, child: TextField(controller: _macCtrl, decoration: const InputDecoration(labelText: 'Dirección MAC', border: OutlineInputBorder(), isDense: true))),
            FilledButton.icon(onPressed: _registrarSerie, icon: const Icon(Icons.qr_code), label: const Text('Registrar ONT')),
          ],
        )),
        const SizedBox(height: 16),
        _card('ALTA DE NUEVA BOBINA DE CABLE', Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            SizedBox(width: 200, child: TextField(controller: _bobinaCtrl, decoration: const InputDecoration(labelText: 'Código Bobina', border: OutlineInputBorder(), isDense: true))),
            SizedBox(width: 150, child: TextField(controller: _metrosBobCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Metraje (m)', border: OutlineInputBorder(), isDense: true))),
            FilledButton.icon(onPressed: _registrarBobina, icon: const Icon(Icons.add_circle_outline), label: const Text('Agregar Bobina')),
          ],
        )),
        const SizedBox(height: 16),
        _card('INVENTARIO DE BOBINAS (ALERTA RN-05 < ${AlmacenState.metrajeMinBobina.toStringAsFixed(0)} m)', SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: DataTable(
            headingRowColor: WidgetStateProperty.all(const Color(0xFFEAF0F8)),
            columns: const [DataColumn(label: Text('Bobina')), DataColumn(label: Text('Lote')), DataColumn(label: Text('Saldo Actual')), DataColumn(label: Text('Estado'))],
            rows: AlmacenState.bobinas.map((b) {
              final bajo = (b['saldo'] as double) < AlmacenState.metrajeMinBobina;
              return DataRow(cells: [
                DataCell(Text(b['codigo'], style: const TextStyle(fontWeight: FontWeight.bold))),
                DataCell(Text(b['lote'])),
                DataCell(Text('${(b['saldo'] as double).toStringAsFixed(0)} m', style: TextStyle(color: bajo ? Colors.red : Colors.black, fontWeight: FontWeight.bold))),
                DataCell(_badge(bajo ? 'Metraje bajo (<${AlmacenState.metrajeMinBobina.toStringAsFixed(0)}m)' : b['estado'], bajo ? Colors.red : Colors.green)),
              ]);
            }).toList(),
          ),
        )),
      ],
    );
  }
}

// ============================================================================
// 6. COMPRAS A PROVEEDOR (INCREMENTA STOCK REAL Y KARDEX)
// ============================================================================
class ComprasOperativoView extends StatefulWidget {
  final String user;
  final VoidCallback onActualizar;
  const ComprasOperativoView({super.key, required this.user, required this.onActualizar});
  @override
  State<ComprasOperativoView> createState() => _ComprasOperativoViewState();
}

class _ComprasOperativoViewState extends State<ComprasOperativoView> {
  String _skuSel = 'CON-SCAPC';
  final _cantCtrl = TextEditingController(text: '200');
  final _provCtrl = TextEditingController(text: 'Fibras Andinas S.A.C.');

  void _registrarIngresoCompra() {
    final cant = double.tryParse(_cantCtrl.text) ?? 0;
    if (cant <= 0) return;

    setState(() {
      final mat = AlmacenState.materiales.firstWhere((m) => m['sku'] == _skuSel);
      mat['stock'] = (mat['stock'] as double) + cant;
      AlmacenState.correlativoOC++;
      final oc = 'OC-2026-0${AlmacenState.correlativoOC}';

      AlmacenState.kardex.insert(0, {
        'fecha': AlmacenState.horaActual(),
        'tipo': 'Ingreso',
        'doc': oc,
        'detalle': '${mat['nombre']} (${_provCtrl.text})',
        'entrada': '${cant.toStringAsFixed(0)} ${mat['unidad']}',
        'salida': '',
        'usuario': widget.user,
      });
    });

    widget.onActualizar();
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(backgroundColor: Colors.green, content: Text('Compra ingresada. Stock actualizado en Catálogo y Kardex.')));
  }

  @override
  Widget build(BuildContext context) {
    return _card('REGISTRAR INGRESO POR ORDEN DE COMPRA (CU-05)', Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            SizedBox(width: 240, child: TextField(controller: _provCtrl, decoration: const InputDecoration(labelText: 'Proveedor', border: OutlineInputBorder(), isDense: true))),
            SizedBox(
              width: 270,
              child: DropdownButtonFormField<String>(
                value: _skuSel,
                decoration: const InputDecoration(labelText: 'Material comprado', border: OutlineInputBorder(), isDense: true),
                items: AlmacenState.materiales.map((m) => DropdownMenuItem<String>(value: m['sku'], child: Text('${m['sku']} · ${m['nombre']}', overflow: TextOverflow.ellipsis))).toList(),
                onChanged: (v) => setState(() => _skuSel = v!),
              ),
            ),
            SizedBox(width: 140, child: TextField(controller: _cantCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Cantidad', border: OutlineInputBorder(), isDense: true))),
          ],
        ),
        const SizedBox(height: 16),
        Align(
          alignment: Alignment.centerRight,
          child: FilledButton.icon(onPressed: _registrarIngresoCompra, icon: const Icon(Icons.save_alt), label: const Text('Ingresar Mercadería a Almacén')),
        ),
      ],
    ));
  }
}

// ============================================================================
// 7. REPORTES DE MERMA POR CUADRILLA
// ============================================================================
class ReportesOperativosView extends StatelessWidget {
  const ReportesOperativosView({super.key});
  @override
  Widget build(BuildContext context) {
    return _card('REPORTE DE CONSUMO Y MERMAS POR CUADRILLA (CU-06)', SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        headingRowColor: WidgetStateProperty.all(const Color(0xFFEAF0F8)),
        columns: const [DataColumn(label: Text('Cuadrilla')), DataColumn(label: Text('Órdenes')), DataColumn(label: Text('Cable Instalado')), DataColumn(label: Text('Merma')), DataColumn(label: Text('% Merma')), DataColumn(label: Text('Evaluación'))],
        rows: AlmacenState.estadisticasCuadrillas.map((c) {
          final double inst = c['instalado'] as double;
          final double mer = c['merma'] as double;
          final double pct = (mer / (inst + mer)) * 100;
          final bool excede = pct > AlmacenState.mermaMaxPermitida;
          return DataRow(cells: [
            DataCell(Text(c['cod'], style: const TextStyle(fontWeight: FontWeight.bold))),
            DataCell(Text('${c['ordenes']}')),
            DataCell(Text('${inst.toStringAsFixed(0)} m')),
            DataCell(Text('${mer.toStringAsFixed(0)} m')),
            DataCell(Text('${pct.toStringAsFixed(1)} %', style: TextStyle(fontWeight: FontWeight.bold, color: excede ? Colors.red : Colors.black))),
            DataCell(_badge(excede ? 'Excede (${AlmacenState.mermaMaxPermitida.toStringAsFixed(0)}%)' : 'Dentro de límite', excede ? Colors.red : Colors.green)),
          ]);
        }).toList(),
      ),
    ));
  }
}

// ============================================================================
// 8. ADMINISTRACIÓN DE USUARIOS, ROLES Y PARÁMETROS (RBAC)
// ============================================================================
class UsuariosParametrosOperativoView extends StatefulWidget {
  final String rol;
  final VoidCallback onActualizar;
  const UsuariosParametrosOperativoView({super.key, required this.rol, required this.onActualizar});
  @override
  State<UsuariosParametrosOperativoView> createState() => _UsuariosParametrosOperativoViewState();
}

class _UsuariosParametrosOperativoViewState extends State<UsuariosParametrosOperativoView> {
  final _mermaCtrl = TextEditingController(text: AlmacenState.mermaMaxPermitida.toStringAsFixed(0));
  final _metrajeCtrl = TextEditingController(text: AlmacenState.metrajeMinBobina.toStringAsFixed(0));
  final _uCtrl = TextEditingController();
  final _nCtrl = TextEditingController();
  final _pCtrl = TextEditingController(text: '1234');
  String _rolSel = 'Almacenero Técnico';

  void _crearUsuario() {
    final u = _uCtrl.text.trim().toLowerCase();
    final n = _nCtrl.text.trim();
    if (u.isEmpty || n.isEmpty) return;
    if (AlmacenState.usuarios.any((item) => item['user'] == u)) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(backgroundColor: Colors.red, content: Text('El usuario ya existe.')));
      return;
    }
    setState(() {
      AlmacenState.usuarios.add({'user': u, 'pass': _pCtrl.text.trim(), 'nombre': n, 'rol': _rolSel, 'activo': true});
      _uCtrl.clear();
      _nCtrl.clear();
    });
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(backgroundColor: Colors.green, content: Text('Usuario "$u" creado con rol $_rolSel.')));
  }

  @override
  Widget build(BuildContext context) {
    if (widget.rol != 'Administrador') {
      return _card('ACCESO DENEGADO — SEGURIDAD RBAC (RNF-03)', Text('Tu rol actual es "${widget.rol}". Solo el Administrador (usuario: admin) puede gestionar roles y parámetros.', style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold)));
    }

    return Column(
      children: [
        _card('CREAR NUEVO USUARIO Y ASIGNAR ROL', Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            SizedBox(width: 160, child: TextField(controller: _uCtrl, decoration: const InputDecoration(labelText: 'Usuario login', border: OutlineInputBorder(), isDense: true))),
            SizedBox(width: 210, child: TextField(controller: _nCtrl, decoration: const InputDecoration(labelText: 'Nombre completo', border: OutlineInputBorder(), isDense: true))),
            SizedBox(width: 120, child: TextField(controller: _pCtrl, decoration: const InputDecoration(labelText: 'Clave', border: OutlineInputBorder(), isDense: true))),
            SizedBox(
              width: 220,
              child: DropdownButtonFormField<String>(
  isExpanded: true,
                value: _rolSel,
                decoration: const InputDecoration(labelText: 'Rol del sistema', border: OutlineInputBorder(), isDense: true),
                items: ['Almacenero Técnico', 'Liquidador de Obra', 'Encargado de Compras', 'Supervisor de Planta', 'Administrador'].map((r) => DropdownMenuItem(value: r, child: Text(r))).toList(),
                onChanged: (v) => setState(() => _rolSel = v!),
              ),
            ),
            FilledButton.icon(style: FilledButton.styleFrom(backgroundColor: const Color(0xFF2E7D32)), onPressed: _crearUsuario, icon: const Icon(Icons.person_add), label: const Text('Crear')),
          ],
        )),
        const SizedBox(height: 16),
        _card('GESTIÓN DE USUARIOS Y ACTIVACIÓN', SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: DataTable(
            headingRowColor: WidgetStateProperty.all(const Color(0xFFEAF0F8)),
            columns: const [DataColumn(label: Text('Usuario')), DataColumn(label: Text('Nombre')), DataColumn(label: Text('Rol')), DataColumn(label: Text('Estado')), DataColumn(label: Text('Activar / Desactivar'))],
            rows: AlmacenState.usuarios.map((u) {
              final act = u['activo'] as bool;
              return DataRow(cells: [
                DataCell(Text(u['user'], style: const TextStyle(fontWeight: FontWeight.bold))),
                DataCell(Text(u['nombre'])),
                DataCell(Text(u['rol'])),
                DataCell(_badge(act ? 'Activo' : 'Inactivo', act ? Colors.green : Colors.red)),
                DataCell(Switch(
                  value: act,
                  onChanged: u['user'] == 'admin' ? null : (val) => setState(() => u['activo'] = val),
                )),
              ]);
            }).toList(),
          ),
        )),
        const SizedBox(height: 16),
        _card('PARÁMETROS DE REGLAS DE NEGOCIO (RN-04 Y RN-05)', Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            SizedBox(width: 200, child: TextField(controller: _mermaCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Merma máxima (%)', border: OutlineInputBorder(), isDense: true))),
            SizedBox(width: 220, child: TextField(controller: _metrajeCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Metraje mín. bobina (m)', border: OutlineInputBorder(), isDense: true))),
            FilledButton(
              onPressed: () {
                setState(() {
                  AlmacenState.mermaMaxPermitida = double.tryParse(_mermaCtrl.text) ?? 5.0;
                  AlmacenState.metrajeMinBobina = double.tryParse(_metrajeCtrl.text) ?? 150.0;
                });
                widget.onActualizar();
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Parámetros técnicos actualizados en todo el sistema.')));
              },
              child: const Text('Guardar Parámetros'),
            ),
          ],
        )),
      ],
    );
  }
}

Widget _card(String titulo, Widget child) {
  return Container(
    width: double.infinity,
    padding: const EdgeInsets.all(20),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10), border: Border.all(color: const Color(0xFFDCE3EC))),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(titulo, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Color(0xFF0F294A), letterSpacing: 0.3)),
        const SizedBox(height: 14),
        child,
      ],
    ),
  );
}

Widget _badge(String texto, MaterialColor color) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
    decoration: BoxDecoration(color: color.shade50, borderRadius: BorderRadius.circular(20), border: Border.all(color: color.shade200)),
    child: Text(texto, style: TextStyle(color: color.shade800, fontSize: 12, fontWeight: FontWeight.w600)),
  );
}