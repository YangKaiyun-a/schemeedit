#ifndef WORKNODEDETAILS_H
#define WORKNODEDETAILS_H

#include <QJsonObject>
#include <QObject>

#include "data/db/dataaccess.h"

class WorkNodeDetails : public DataAccess {
  Q_OBJECT
 public:
  explicit WorkNodeDetails(QObject *parent = nullptr);

  enum WorkNodeDetailsEnum {

    worknode_details_name,
    worknode_config_deails,

  };
  Q_ENUM(WorkNodeDetailsEnum);

 signals:

 public:
  QJsonObject getConfigDetails(QString name);

 private:
  void createTableStruct() override;

  // 将参数写在这里
 private:
  QString m_name = "worknode_details_name";
  QString m_config = "worknode_config_deails";
};

#endif  // WORKNODEDETAILS_H
