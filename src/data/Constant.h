#ifndef CONSTANT_H
#define CONSTANT_H

#include <QDir>
#include <QJsonArray>
#include <QJsonDocument>
#include <QJsonObject>
#include <QObject>
#include <QSqlDatabase>

// 定义常用的常量
namespace Constant {

// 策略参数
enum PipettingType {
  imbibing,  // 吸液
  spray,     // 喷液
  blowing    // 吹打
};

enum IsConfig { YES = 0, NO = 1 };

};  // namespace Constant

// 需要初始化的数据
struct GlobConstant {
  // 设置单例
  static GlobConstant& Get() {
    static GlobConstant m_globConstant;
    return m_globConstant;
  }

  GlobConstant() {}
  ~GlobConstant() {}

  // config的目录
  QDir configDir;

  // config的文件路径
  QString configFile;

  // data的目录
  QDir dataDir;

  // 流程中暂存的数据
  QString processDataFile;

  // 节点名称
  QString m_node = "c_node";
  // 分支名称
  QString m_parallel = "parallel_nodes";
};

#endif  // CONSTANT_H
