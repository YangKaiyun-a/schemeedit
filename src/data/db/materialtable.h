#ifndef MATERIALTABLE_H
#define MATERIALTABLE_H

#include <QJsonArray>
#include <QJsonObject>
#include <QObject>

#include "data/db/dataaccess.h"

class MaterialTable : public DataAccess {
  Q_OBJECT
 public:
  explicit MaterialTable(QObject *parent = nullptr);

  enum MaterialEnum {
    material_id,  // id
    name,
    c_name,
    desc,  // 描述
    temp_material,
    m_type  // 物品种类

  };
  Q_ENUM(MaterialEnum);

  // 物料种类
  enum MaterialType {
    otherMaterial,
    spear,    // 枪头
    reagent,  // 试剂
    mixture,  // 混合液
  };
  Q_ENUM(MaterialType);

 signals:

 public:
  QJsonArray getAllMaterialArray();

 private:
  void createTableStruct() override;

 private:
  // 添加需要查询的数据
  QString m_name = "name";
  QString m_cName = "c_name";
};

#endif  // MATERIALTABLE_H
