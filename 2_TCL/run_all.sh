#!/bin/bash
# 모든 실습 스크립트를 순서대로 실행 (90_exercise 제외)
#   사용법 : ./run_all.sh          전체 실행
#            ./run_all.sh 07       07 로 시작하는 파일만 실행
#   16_user_input.tcl 은 키보드 입력 대신 예시 입력을 자동으로 넣어 실행합니다.
cd "$(dirname "$0")" || exit 1
if ! command -v tclsh >/dev/null 2>&1; then
    echo "tclsh not found. Install : sudo apt install tcl  (or)  sudo dnf install tcl"
    exit 1
fi
for f in ${1:-[0-9]}*.tcl; do
    [ "$f" = "90_exercise.tcl" ] && continue
    echo "=================================================="
    echo " $f"
    echo "=================================================="
    if [ "$f" = "16_user_input.tcl" ]; then
        printf "Tester\n3 5\n50\n25\n75\n12\n88\n63\n37\n" | tclsh "$f"
    else
        tclsh "$f" || echo "!! $f exited with error"
    fi
    echo
done
