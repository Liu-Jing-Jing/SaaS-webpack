import React from 'react';

const Button = ({ type = 'default', disabled = false, text, children, onClick }) => {
  const handleClick = () => {
    if (!disabled && onClick) {
      onClick();
    }
  };

  const buttonClass = `weui_btn ${
    disabled ? 'weui_btn_disabled' : 
    type === 'primary' ? 'weui_btn_primary' : 
    type === 'warn' ? 'weui_btn_warn' : 
    type === 'default' ? 'weui_btn_default' : ''
  }`;

  return (
    <a 
      href="javascript:;" 
      className={buttonClass} 
      onClick={handleClick}
    >
      {text}{children}
    </a>
  );
};

export default Button;