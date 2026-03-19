import React from 'react';

const Icon = ({ type, className, ...props }) => {
  const iconClass = type ? `weui_icon_${type}` : '';
  const combinedClass = className ? `${iconClass} ${className}` : iconClass;

  return (
    <i className={combinedClass} {...props}></i>
  );
};

export default Icon;