#!/bin/bash

# NoteAI Automation Test Runner Script
# This script provides easy commands to run different test configurations

set -e  # Exit on any error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Default values
PLATFORM="android"
OUTPUT_DIR="results"
TEST_SUITE=""
TAGS=""
APPIUM_PORT="4723"

# Function to print colored output
print_info() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Function to show usage
show_usage() {
    echo "NoteAI Automation Test Runner"
    echo "Usage: $0 [OPTIONS]"
    echo ""
    echo "Options:"
    echo "  -p, --platform PLATFORM    Platform to test (android/ios) [default: android]"
    echo "  -t, --tags TAGS            Run tests with specific tags"
    echo "  -s, --suite SUITE          Test suite to run (e2e/features)"
    echo "  -o, --output DIR           Output directory for reports [default: results]"
    echo "  --port PORT                Appium server port [default: 4723]"
    echo "  -h, --help                 Show this help message"
    echo ""
    echo "Examples:"
    echo "  $0 --suite e2e --platform android"
    echo "  $0 --suite features --tags audio"
    echo "  $0 --platform ios --tags 'smoke or critical'"
    echo ""
    echo "Test Suites:"
    echo "  e2e         Run end-to-end test (noteai_end_to_end_test.robot)"
    echo "  features    Run individual feature tests (individual_feature_tests.robot)"
    echo "  all         Run all tests"
    echo ""
    echo "Common Tags:"
    echo "  smoke       Smoke tests"
    echo "  critical    Critical functionality tests"
    echo "  audio       Audio-related tests"
    echo "  translation Translation feature tests"
    echo "  quiz        Quiz generation tests"
}

# Function to check prerequisites
check_prerequisites() {
    print_info "Checking prerequisites..."
    
    # Check if Python is installed
    if ! command -v python3 &> /dev/null; then
        print_error "Python 3 is not installed or not in PATH"
        exit 1
    fi
    
    # Check if Robot Framework is installed
    if ! python3 -c "import robot" &> /dev/null; then
        print_error "Robot Framework is not installed. Run: pip install -r requirements.txt"
        exit 1
    fi
    
    # Check if Appium server is running
    if ! curl -s "http://localhost:${APPIUM_PORT}/wd/hub/status" &> /dev/null; then
        print_warning "Appium server is not running on port ${APPIUM_PORT}"
        print_info "Start Appium server with: appium --port ${APPIUM_PORT}"
        exit 1
    fi
    
    print_success "Prerequisites check passed"
}

# Function to create output directory
setup_output_dir() {
    if [ ! -d "$OUTPUT_DIR" ]; then
        mkdir -p "$OUTPUT_DIR"
        print_info "Created output directory: $OUTPUT_DIR"
    fi
}

# Function to run tests
run_tests() {
    local robot_args=""
    local test_file=""
    
    # Set test file based on suite
    case $TEST_SUITE in
        "e2e")
            test_file="tests/noteai_end_to_end_test.robot"
            ;;
        "features")
            test_file="tests/individual_feature_tests.robot"
            ;;
        "all")
            test_file="tests/"
            ;;
        *)
            print_error "Invalid test suite: $TEST_SUITE"
            print_info "Valid suites: e2e, features, all"
            exit 1
            ;;
    esac
    
    # Build Robot Framework arguments
    robot_args="--outputdir $OUTPUT_DIR"
    robot_args="$robot_args --variable PLATFORM:$PLATFORM"
    
    if [ ! -z "$TAGS" ]; then
        robot_args="$robot_args --include $TAGS"
    fi
    
    # Add timestamp to output files
    local timestamp=$(date +"%Y%m%d_%H%M%S")
    robot_args="$robot_args --output output_${timestamp}.xml"
    robot_args="$robot_args --log log_${timestamp}.html"
    robot_args="$robot_args --report report_${timestamp}.html"
    
    print_info "Running tests with configuration:"
    print_info "  Platform: $PLATFORM"
    print_info "  Test Suite: $TEST_SUITE"
    print_info "  Test File: $test_file"
    if [ ! -z "$TAGS" ]; then
        print_info "  Tags: $TAGS"
    fi
    print_info "  Output Directory: $OUTPUT_DIR"
    
    # Run the tests
    print_info "Starting test execution..."
    if robot $robot_args $test_file; then
        print_success "Tests completed successfully!"
        print_info "Reports available in: $OUTPUT_DIR"
    else
        print_error "Tests failed! Check reports in: $OUTPUT_DIR"
        exit 1
    fi
}

# Parse command line arguments
while [[ $# -gt 0 ]]; do
    case $1 in
        -p|--platform)
            PLATFORM="$2"
            shift 2
            ;;
        -t|--tags)
            TAGS="$2"
            shift 2
            ;;
        -s|--suite)
            TEST_SUITE="$2"
            shift 2
            ;;
        -o|--output)
            OUTPUT_DIR="$2"
            shift 2
            ;;
        --port)
            APPIUM_PORT="$2"
            shift 2
            ;;
        -h|--help)
            show_usage
            exit 0
            ;;
        *)
            print_error "Unknown option: $1"
            show_usage
            exit 1
            ;;
    esac
done

# Validate platform
if [[ "$PLATFORM" != "android" && "$PLATFORM" != "ios" ]]; then
    print_error "Invalid platform: $PLATFORM. Must be 'android' or 'ios'"
    exit 1
fi

# Set default test suite if not specified
if [ -z "$TEST_SUITE" ]; then
    TEST_SUITE="e2e"
    print_info "No test suite specified, using default: $TEST_SUITE"
fi

# Main execution
print_info "NoteAI Automation Test Runner Started"
check_prerequisites
setup_output_dir
run_tests
print_success "Test execution completed!"
