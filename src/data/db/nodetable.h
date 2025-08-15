#ifndef NODETABLE_H
#define NODETABLE_H

#include <utils/stringutils.h>

#include <QObject>
#include <QSettings>
#include <QSqlDatabase>
#include <QSqlError>

#include "dataaccess.h"
#include "worknodedetails.h"

struct NodeTableStruct : public QObject {
  Q_OBJECT

 public:
  Q_PROPERTY(QString node_name MEMBER node_name)
  Q_PROPERTY(QString node_c_name MEMBER node_c_name)
  Q_PROPERTY(QString node_config MEMBER node_config);
  Q_PROPERTY(QString node_property MEMBER node_property);
  Q_PROPERTY(QString is_config MEMBER is_config);
  Q_PROPERTY(QString node_module MEMBER node_module);

  QString node_name = "node_name";          // 动作名称
  QString node_c_name = "node_c_name";      // 执行动作机构
  QString node_config = "node_config";      // tip头类型
  QString node_property = "node_property";  // 板位名称
  QString is_config = "is_config";          // 位置索引
  QString node_module = "node_module";      // 阶段名称
};

class NodeTable : public DataAccess {
  Q_OBJECT

 public:
  explicit NodeTable(QObject* parent = nullptr);
  ~NodeTable();

  // 动作节点表的内容
  enum NodeTableEnum {
    id = 0,
    node_name,    // 动作节点的名称
    node_c_name,  // 动作节点的名称(中文)
    node_config,  // 动作对应的json
    node_property,
    is_config,  // 是否可配置
    node_module,
    node_ui,
  };
  Q_ENUM(NodeTableEnum)

  enum ModuleType {
    Ohter = 0,           // 其他模块
    Run,                 // 运行
    Config,              // 配置
    DP24,                // DP24
    PCR,                 // PCR
    Stack,               // 堆栈
    MagneticAbsorption,  // 吸磁
    ColdStorage,         // 冷存
    Oscillation,         // 震荡
    Transshipment,       // 转运
    HeatSeal,            // 热封
    Clasp,               // 卡扣
    Waste,               // 废料
    Reset                // 复位
  };
  Q_ENUM(ModuleType)

 public:
  QJsonObject getNodeTableJson(QString name);  // 获取表中数据后处理
  QVariantList getNodeUIJson(QVariantMap data,
                             QString name);      // 获取表中数据后处理
  QJsonObject getNodeUIJsonParam(QString name);  // 获取表中数据后处理
  QVariantMap getCEContrast();                   // 中英文的对照
  QString getCName(QString name);  // 通过英文获取中文名称
  QVariantMap getModule(NodeTable::ModuleType type);  // 获取模块
  int getModuleRefer(QString name);  // 获取英文和类型参照

 signals:

 private:
  void createTableStruct() override;

 private:
  QVariantList m_nodeLists;  // 节点的数据
  WorkNodeDetails* W;
};

#endif  // NODETABLE_H
