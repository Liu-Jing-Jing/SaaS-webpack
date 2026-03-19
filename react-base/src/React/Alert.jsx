import React from 'react';

const Alert = ({ show = false, title, text = '确定', children, onHide, onShow }) => {
  const handleHide = () => {
    if (onHide) onHide();
  };

  React.useEffect(() => {
    if (show && onShow) {
      onShow();
    }
  }, [show, onShow]);

  if (!show) return null;

  return (
    <div className="weui_dialog_alert" id="dialog2">
      <div className="weui_mask"></div>
      <div className="weui_dialog">
        <div className="weui_dialog_hd">
          <strong className="weui_dialog_title">{title}</strong>
        </div>
        <div className="weui_dialog_bd">
          {children}
        </div>
        <div className="weui_dialog_ft">
          <a href="javascript:;" className="weui_btn_dialog primary" onClick={handleHide}>
            {text}
          </a>
        </div>
      </div>
    </div>
  );
};

export default Alert;