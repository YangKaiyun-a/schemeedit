#ifndef MAGNENTICBARTABLE_H
#define MAGNENTICBARTABLE_H

#include <QJsonArray>
#include <QJsonObject>
#include <QObject>

#include "dataaccess.h"

struct MagnenticBarStruct : public QObject {
  Q_OBJECT
  Q_PROPERTY(QString magnentic_bar_config_id MEMBER magnentic_bar_config_id);
  Q_PROPERTY(QString name MEMBER name);
  Q_PROPERTY(QString target_position MEMBER target_position);
  Q_PROPERTY(QString speed MEMBER speed);

 public:
  QString name = "name";
  QString magnentic_bar_config_id = "magnentic_bar_config_id";
  QString target_position = "target_position";
  QString speed = "speed";
};

class MagnenticBarTable : public DataAccess {
  Q_OBJECT
 public:
  explicit MagnenticBarTable(QObject *parent = nullptr);

 public:
  QJsonArray getAllMagnenticBarArray();

 private:
  void createTableStruct() override;

 signals:
};

#endif  // MAGNENTICBARTABLE_H
