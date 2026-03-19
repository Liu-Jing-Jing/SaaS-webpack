import React from 'react';

const Group = ({ title, children }) => {
  return (
    <div>
      {title && <div className="weui_cells_title">{title}</div>}
      <div className={`weui_cells ${title ? '' : 'no_group_title'}`}>
        {children}
      </div>
    </div>
  );
};

export default Group;