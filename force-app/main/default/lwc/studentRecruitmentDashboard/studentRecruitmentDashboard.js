
import { LightningElement, wire } from 'lwc';
import getDashboardData from
    '@salesforce/apex/StudentRecruitmentDashboardController.getDashboardData';

const COLUMNS = [
    {
        label: 'Student Name',
        fieldName: 'studentName',
        type: 'text'
    },
    {
        label: 'Roll Number',
        fieldName: 'Roll_Number__c',
        type: 'text'
    },
    {
        label: 'Email',
        fieldName: 'Email__c',
        type: 'email'
    },
    {
        label: 'CGPA',
        fieldName: 'CGPA__c',
        type: 'number'
    },
    {
        label: 'Graduation Year',
        fieldName: 'Graduation_Year__c',
        type: 'number'
    },
    {
        label: 'Eligibility',
        fieldName: 'Eligibility_Status__c',
        type: 'text'
    },
    {
        label: 'Placement',
        fieldName: 'Placement_Status__c',
        type: 'text'
    }
];

export default class StudentRecruitmentDashboard
    extends LightningElement {

    columns = COLUMNS;
    students = [];
    searchKey = '';
    error;
    isLoading = true;

    totalStudents = 0;
    eligibleStudents = 0;
    placedStudents = 0;

    @wire(getDashboardData)
    wiredDashboard({ data, error }) {

        this.isLoading = false;

        if (data) {
            this.error = undefined;

            this.totalStudents = data.totalStudents;
            this.eligibleStudents = data.eligibleStudents;
            this.placedStudents = data.placedStudents;

            this.students = data.students.map(student => ({
                ...student,
                studentName:
                    `${student.First_Name__c || ''} ${student.Last_Name__c || ''}`.trim()
            }));

        } else if (error) {
            this.students = [];
            this.error = this.reduceError(error);
        }
    }

    handleSearch(event) {
        this.searchKey = event.target.value.toLowerCase();
    }

    get filteredStudents() {

        if (!this.searchKey) {
            return this.students;
        }

        return this.students.filter(student => {

            const searchableText = [
                student.studentName,
                student.Roll_Number__c,
                student.Email__c
            ].join(' ').toLowerCase();

            return searchableText.includes(this.searchKey);
        });
    }

    get hasStudents() {
        return this.filteredStudents.length > 0;
    }

    get showEmptyMessage() {
        return !this.isLoading &&
            !this.error &&
            this.filteredStudents.length === 0;
    }

    reduceError(error) {
        if (Array.isArray(error.body)) {
            return error.body.map(item => item.message).join(', ');
        }

        return error.body?.message ||
            error.message ||
            'Unable to load student records.';
    }
}