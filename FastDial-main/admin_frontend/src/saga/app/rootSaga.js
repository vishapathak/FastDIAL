import { all } from 'redux-saga/effects';
import adminSaga from '../features/admin/adminSaga';

export default function* rootSaga() {
  yield all([adminSaga()]);
}
