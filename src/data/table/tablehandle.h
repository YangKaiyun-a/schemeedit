#ifndef TABLEHANDLE_H
#define TABLEHANDLE_H

#include <QObject>

class TableHandle : public QObject
{
    Q_OBJECT
public:
    explicit TableHandle(QObject *parent = nullptr);

signals:

};

#endif // TABLEHANDLE_H
