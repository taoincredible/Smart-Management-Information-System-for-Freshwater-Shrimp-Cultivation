<template>
  <div class="fish-farm-info">
    <!-- Title Section -->
    <div class="title-section">
      <h2>养殖户信息</h2>
    </div>

    <!-- Data Section -->
    <div class="data-section">
      <div class="data-row">
        <div class="data-cell1">
          <span class="field-name">联系人：{{ contactPerson }}</span>
          
        </div>
  
      </div>
      <div class="data-row">
        <div class="data-cell1">
          <span class="field-name">电话：{{ phoneNumber }}</span>
        
        </div>
   
      </div>
      <div class="data-row">
        <div class="data-cell1">
          <span class="field-name">养殖面积(亩):{{ farmingArea }}</span>
   
        </div>
    
       
      
      </div>
    </div>
  </div>
</template>
  
<script>
import { mapState } from 'vuex';
export default {
  data() {
    return {
      contactPerson: '', // Assign the actual data from the backend
      phoneNumber: '', // Assign the actual data from the backend
      farmingArea: '', // Assign the actual data from the backend
    };
  },
  mounted() {
    this.loadPost();
  },
  computed: {

    ...mapState(['userid']),

  },
  methods: {
    loadPost() {
      const userData = JSON.parse(sessionStorage.getItem('CurUser'));
      console.log('9898989', userData)
      if (userData) {
        if (userData.rolename === "1") {
          const searchKeyword = userData.userid;
          console.log('989898900000011111')
          this.$axios.post(this.$httpUrl + '/fishfarm/listPage', {
            pageSize: 99,
            pageNum: 1,
            searchKeyword: searchKeyword,
          }).then(res => res.data).then(res => {
            console.log(res);
            const firstRecord = res.data[0];
            this.contactPerson = firstRecord.legalrepresentative;
            this.phoneNumber = firstRecord.phonenumber;
            this.farmingArea = firstRecord.totalpondarea;
          });
        } else {
          console.log('9898989000000')
          const searchKeyword = this.userid;
          this.$axios.post(this.$httpUrl + '/fishfarm/listPage', {
            pageSize: 99,
            pageNum: 1,
            searchKeyword: searchKeyword,
          }).then(res => res.data).then(res => {
            console.log(res);
            const firstRecord = res.data[0];
            this.contactPerson = firstRecord.legalrepresentative;
            this.phoneNumber = firstRecord.phonenumber;
            this.farmingArea = firstRecord.totalpondarea;
          });
        }

      } else {
        console.error('User data not found in sessionStorage');
      }
    },
  },
};
</script>
  
<style scoped>
.fish-farm-info {
  border: #000 solid 3px;
  border-bottom: 0px;
  background: linear-gradient(0deg, #2b6378, #002c41);
  color: #FFFFFF;
  /* Wh                                                                    ite */
  padding: 0px;

}

.title-section h2 {
  margin: 0;
  /* Remove default margin */
  text-align: center;
  /* Center the title */
  color: #72e9ff;
  font-size: 20px;
  padding-top: 5px;

}


.data-row {
  display: flex;
  margin-top: 5px;
  /* Add margin between rows */
}

.data-cell {
  flex: 1;
  display: flex;
  flex-direction: column;
  border: 1px solid #3498db;
  border-radius: 10px;
  box-shadow: 0 4px 8px rgba(52, 152, 219, 0.5);
  padding: 10px;
  padding-right: 5px;
  margin: 0px;
}

.data-cell1 {
  width: 200px;
  border: 1px solid #3498db;
  border-radius: 10px;
  box-shadow: 0 4px 8px rgba(52, 152, 219, 0.5);
  padding: 10px;
  margin-bottom:5px;
  margin-left: 15px;

}

.field-name {
  font-weight: bold;
  font-size: 14px;
}

/* Add your additional styles here */
</style>
  