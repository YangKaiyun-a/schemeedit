#ifndef TESTCLASS_H
#define TESTCLASS_H

#include <QJsonObject>
#include <QList>
#include <QObject>

class TestClass : public QObject
{
  Q_OBJECT
public:
  explicit TestClass(QObject* parent = nullptr);

  static TestClass& GetInstance()
  {
    static TestClass m_TestClass;
    return m_TestClass;
  }

signals:

private:
};

#endif // TESTCLASS_H
