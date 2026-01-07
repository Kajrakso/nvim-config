return {
    s("err_skel", fmta([[
    <>
    using namespace std;

    void error(string s){
        throw runtime_error(s);
    }
    void error(string s1, string s2){
        throw runtime_error(s1 + s2);
    }

    int main(){
        try{
            <>
            return 0;
        }

        // error handeling
        catch (exception& e ){
            cerr << "error: " << e.what() << endl;
            return 1;
        }

        catch (...) {
            cerr << "Unknown error..." << endl;
            return 2;
        }
    }]], {i(1), i(0)})),
},
{}
