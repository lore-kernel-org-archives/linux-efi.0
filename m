Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797950664;
	b=LpQhAQhn2+K23wLL8a8xCS6lEGtEtI+LfvoAIu83mJXcHEVaRbddMjmAw4EZkukrX0nA
	 FUFG4frwOCMuCMY9n6WyWwl7P9g5YCv+o9PleovtVVsreJWNCOznu6V6qbhqprlfawFgs
	 kJfDVMUqV3Uuzvc0WkuwuwX5CL9JMEKvqGMdPR38RYG9O9oq7dWf2TLE0AZri6nTh3OTs
	 K+yjVtC173iUXrft/ZGn71Rg9ZKKd4MP0353o5fcz3vCP7Gjds3Tda4PjJ2s/Loe6icau
	 CgMstqcqWY/93x35rY4FFSLI98z9jL+zRFwMsd0XCaeGqUiSW5YRe5/d8hLnkqwF4Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797950664;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=ZKbrSk7f7XQXgOBgP5BQTRfqSaz+2HZxkGHG1UbFdS0=;
	b=FWL5e26rtPcSWhIma/yICEKNJ43WGNzx8J3lXbe7c9TLZHU6tVaj7daQQxcQxtxyENWE
	 cUX5J4BVW2XiIB4Y/X5eAXjm5tA5k2KKk2SovG73fjN9N1VCq42izixCiFPDQ+LqzYshw
	 5T7in3wMnmTsdCdkIIlGZcO8yL9jPOW2lSk5cqxuOtpxO9zFPOaiSzaOR9uqlMH3uYnjr
	 3dSs3+jkVReCevWqM+FEcHSPNkEeVLXv4XNU9l+1+Tq90Q7xojQlPscaeVzOUUqfLVMpo
	 +kRBK+ggiWfB0eYTtmaxv+TtBZb2NWOgBoSRdX9+xZ5j1Br/G0PYRX3dWaohpL1pQgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=f0+H1l2N;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB348606A33D
	for <linux-efi@vger.kernel.org>; Tue, 22 Dec 2026 14:44:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB348606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=f0+H1l2N
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797950664; x=1829486664;
  h=date:from:to:cc:subject:message-id;
  bh=ZKbrSk7f7XQXgOBgP5BQTRfqSaz+2HZxkGHG1UbFdS0=;
  b=f0+H1l2NwfGyt3XaIYTWGpPIdwy+n1rzHjdHCdsDnPbuTX+cmD/Qge9L
   WBb6a7k1emA4rnTcl5YFhHMSYsJMzFRe3nEjOkSOdFavz220l01oVC5ZL
   z8gmVkNz17ta7zqf0VzXGF29x918cR6Mv1P15ZdUuzKLC4i5BZPKYipM1
   xQtrN8yxe6PKWOcCCLObUavnjMTYvy6jlPWqFuTRiaDUZAcUtSO7kHIBs
   pT7Y29lj40q7KxQHXU9i22Qt9swGjCPzQIAoYcqTjH/Ew2wxbbU8xcXZE
   kBiGJpDvWyDvaFj+8fOYoSDencVMARaOrYHg4Ndga7gxa+bmv4ILZDjwo
   w==;
X-CSE-ConnectionGUID: wJU9V4KvQkOpaYXk27DghQ==
X-CSE-MsgGUID: NkGxPBYYTDes0kSkt3g8lQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6992700"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6992700"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 06:44:24 -0800
X-CSE-ConnectionGUID: JrrKHXVMQoGWVI3Q6o9cXA==
X-CSE-MsgGUID: dc4DJe9LQ4iWLTk1Xf8hBw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="19145072"
Received: from lkp-server01.sh.intel.com (HELO b8d787386343) ([10.239.97.150])
  by fmviesa005.fm.intel.com with ESMTP; 22 Dec 2026 06:44:22 -0800
Received: from kbuild by b8d787386343 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xg16B-000000004Jr-27Ui;
	Tue, 22 Dec 2026 14:44:19 +0000
Date: Tue, 22 Dec 2026 22:43:49 +0800
From: kernel test robot <lkp@intel.com>
To: Ard Biesheuvel <ardb@kernel.org>
Cc: linux-efi@vger.kernel.org
Subject: [efi:next] BUILD SUCCESS
 d6ff1d6e0c36b15dd6c2e99cc62aa37c1d1b37aa
Message-ID: <20261222224349.7CfaOloZ-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/efi/efi.git next
branch HEAD: d6ff1d6e0c36b15dd6c2e99cc62aa37c1d1b37aa  efi/libstub: Mark the hex digit table as nonstring

elapsed time: 2951m

configs tested: 225
configs skipped: 3

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                       defconfig    gcc-16.2.0
alpha        randconfig-2000-20261220    gcc-16.2.0
alpha        randconfig-2001-20261220    gcc-14.4.0
alpha        randconfig-2200-20261220    gcc-8.5.0  smatch
alpha       randconfig-r2102-20261220    gcc-8.5.0  cocci
alpha       randconfig-r2104-20261220    gcc-8.5.0  cocci
alpha       randconfig-r2309-20261220    gcc-12.5.0 sparse
arc                         defconfig    gcc-16.2.0
arc          randconfig-2000-20261220    gcc-16.2.0
arc          randconfig-2001-20261220    gcc-10.5.0
arc          randconfig-2002-20261220    gcc-16.2.0
arc          randconfig-2003-20261220    gcc-14.4.0
arc          randconfig-2004-20261220    gcc-12.5.0
arc          randconfig-2005-20261220    gcc-10.5.0
arc          randconfig-2006-20261220    gcc-12.5.0
arc          randconfig-2007-20261220    gcc-8.5.0
arc          randconfig-2200-20261220    gcc-8.5.0  smatch
arc                   tb10x_defconfig    gcc-16.2.0
arm                         defconfig    clang-20
arm          randconfig-2000-20261220    clang-24
arm          randconfig-2001-20261220    gcc-12.5.0
arm          randconfig-2002-20261220    clang-24
arm          randconfig-2003-20261220    clang-19
arm          randconfig-2004-20261220    clang-24
arm          randconfig-2005-20261220    clang-23
arm          randconfig-2006-20261220    gcc-10.5.0
arm          randconfig-2200-20261220    gcc-16.2.0 smatch
arm                   sama5_defconfig    gcc-16.2.0
arm64                       defconfig    gcc-16.2.0
arm64        randconfig-2000-20261220    gcc-15.3.0
arm64        randconfig-2001-20261220    gcc-13.5.0
arm64        randconfig-2002-20261220    gcc-11.5.0
arm64        randconfig-2003-20261220    gcc-13.5.0
arm64        randconfig-2004-20261220    gcc-8.5.0
arm64        randconfig-2005-20261220    gcc-13.5.0
arm64        randconfig-2006-20261220    gcc-8.5.0
arm64        randconfig-2200-20261220    gcc-9.5.0  smatch
arm64       randconfig-r2103-20261220    gcc-8.5.0  cocci
arm64       randconfig-r2308-20261220    gcc-8.5.0  sparse
csky                        defconfig    gcc-16.2.0
csky         randconfig-2000-20261220    gcc-12.5.0
csky         randconfig-2001-20261220    gcc-16.2.0
csky         randconfig-2002-20261220    gcc-12.5.0
csky         randconfig-2003-20261220    gcc-10.5.0
csky         randconfig-2200-20261220    gcc-10.5.0 smatch
hexagon                     defconfig    clang-22
hexagon      randconfig-2000-20261220    clang-24
hexagon      randconfig-2001-20261220    clang-24
hexagon      randconfig-2002-20261220    clang-17
hexagon      randconfig-2003-20261220    clang-24
hexagon      randconfig-2200-20261220    clang-24   smatch
hexagon     randconfig-r2304-20261220    clang-22   sparse
i386                        defconfig    clang-23
i386         randconfig-2000-20261220    gcc-12
i386         randconfig-2001-20261220    clang-23
i386         randconfig-2002-20261220    gcc-12
i386         randconfig-2003-20261220    clang-23
i386         randconfig-2004-20261220    clang-23
i386         randconfig-2005-20261220    gcc-14
i386         randconfig-2006-20261220    clang-23
i386         randconfig-2007-20261220    gcc-14
i386         randconfig-2008-20261220    clang-23
i386         randconfig-2009-20261220    gcc-12
i386         randconfig-2010-20261220    clang-23
i386         randconfig-2011-20261220    gcc-14
i386         randconfig-2012-20261220    clang-23
i386         randconfig-2100-20261220    gcc-13     cocci
i386         randconfig-2101-20261220    clang-23   cocci
i386         randconfig-2102-20261220    clang-23   cocci
i386         randconfig-2103-20261220    clang-23   cocci
i386         randconfig-2104-20261220    clang-23   cocci
i386         randconfig-2105-20261220    gcc-14     cocci
i386         randconfig-2200-20261220    gcc-14     smatch
i386         randconfig-2300-20261220    clang-23   sparse
i386         randconfig-2301-20261220    clang-23   sparse
i386         randconfig-2302-20261220    gcc-14     sparse
i386        randconfig-r2105-20261220    clang-23   cocci
i386        randconfig-r2302-20261220    gcc-14     sparse
i386        randconfig-r2305-20261220    clang-23   sparse
loongarch                   defconfig    clang-22
loongarch    randconfig-2000-20261220    gcc-16.2.0
loongarch    randconfig-2001-20261220    clang-18
loongarch    randconfig-2002-20261220    clang-24
loongarch    randconfig-2003-20261220    clang-20
loongarch    randconfig-2200-20261220    clang-24   smatch
m68k                        defconfig    gcc-16.2.0
m68k         randconfig-2000-20261220    gcc-9.5.0
m68k         randconfig-2001-20261220    gcc-8.5.0
m68k         randconfig-2200-20261220    gcc-15.3.0 smatch
m68k        randconfig-r2106-20261220    gcc-12.5.0 cocci
microblaze                  defconfig    gcc-16.2.0
microblaze   randconfig-2000-20261220    gcc-8.5.0
microblaze   randconfig-2001-20261220    gcc-10.5.0
mips             eyeq6lplus_defconfig    gcc-16.2.0
mips                   ip22_defconfig    gcc-16.2.0
mips          maltasmvp_eva_defconfig    gcc-16.2.0
mips         randconfig-2000-20261220    gcc-14.4.0
mips         randconfig-2001-20261220    gcc-8.5.0
mips         randconfig-2002-20261220    clang-21
mips         randconfig-2200-20261220    clang-24   smatch
mips        randconfig-r2100-20261220    gcc-8.5.0  cocci
mips        randconfig-r2300-20261220    clang-17   sparse
mips        randconfig-r2306-20261220    clang-24   sparse
nios2                       defconfig    gcc-11.5.0
nios2        randconfig-2000-20261220    gcc-8.5.0
nios2        randconfig-2001-20261220    gcc-8.5.0
nios2        randconfig-2002-20261220    gcc-11.5.0
nios2        randconfig-2003-20261220    gcc-8.5.0
nios2        randconfig-2200-20261220    gcc-11.5.0 smatch
openrisc                    defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261220    gcc-16.2.0
openrisc     randconfig-2001-20261220    gcc-16.2.0
openrisc     randconfig-2002-20261220    gcc-12.5.0
openrisc     randconfig-2200-20261220    gcc-10.5.0 smatch
openrisc    randconfig-r2101-20261220    gcc-16.2.0 cocci
parisc                      defconfig    gcc-16.2.0
parisc       randconfig-2000-20261220    gcc-14.4.0
parisc       randconfig-2001-20261220    gcc-8.5.0
parisc       randconfig-2002-20261220    gcc-8.5.0
parisc       randconfig-2003-20261220    gcc-12.5.0
parisc       randconfig-2200-20261220    gcc-16.2.0 smatch
parisc      randconfig-r2110-20261220    gcc-10.5.0 cocci
parisc64                    defconfig    gcc-16.2.0
powerpc      randconfig-2000-20261221    gcc-12.5.0
powerpc      randconfig-2001-20261221    gcc-10.5.0
powerpc      randconfig-2002-20261221    clang-23
powerpc      randconfig-2003-20261220    gcc-15.3.0
powerpc      randconfig-2004-20261220    clang-24
powerpc      randconfig-2200-20261220    gcc-11.5.0 smatch
powerpc     randconfig-r2108-20261220    gcc-11.5.0 cocci
powerpc     randconfig-r2307-20261220    clang-22   sparse
powerpc64    randconfig-2000-20261221    gcc-10.5.0
powerpc64    randconfig-2001-20261221    gcc-12.5.0
powerpc64    randconfig-2002-20261221    gcc-8.5.0
powerpc64    randconfig-2003-20261220    clang-20
powerpc64    randconfig-2004-20261220    gcc-15.3.0
powerpc64    randconfig-2200-20261220    gcc-10.5.0 smatch
powerpc64   randconfig-r2301-20261220    gcc-10.5.0 sparse
riscv                       defconfig    clang-19
riscv            nommu_virt_defconfig    clang-18
riscv        randconfig-2000-20261221    gcc-12.5.0
riscv        randconfig-2001-20261221    clang-24
riscv        randconfig-2002-20261221    gcc-12.5.0
riscv        randconfig-2003-20261221    gcc-10.5.0
riscv        randconfig-2004-20261221    gcc-12.5.0
riscv        randconfig-2005-20261221    clang-17
riscv        randconfig-2006-20261220    gcc-9.5.0
riscv        randconfig-2007-20261220    clang-17
riscv        randconfig-2200-20261220    clang-22   smatch
s390                        defconfig    clang-23
s390         randconfig-2000-20261220    clang-24
s390         randconfig-2001-20261220    gcc-8.5.0
s390         randconfig-2002-20261220    gcc-9.5.0
s390         randconfig-2003-20261220    clang-22
s390         randconfig-2004-20261220    gcc-13.5.0
s390         randconfig-2005-20261220    gcc-15.3.0
s390         randconfig-2006-20261220    gcc-9.5.0
s390         randconfig-2007-20261220    clang-24
s390         randconfig-2200-20261220    gcc-8.5.0  smatch
s390        randconfig-r2303-20261220    gcc-9.5.0  sparse
sh                          defconfig    gcc-16.2.0
sh                    hp6xx_defconfig    gcc-16.2.0
sh           randconfig-2000-20261220    gcc-16.2.0
sh           randconfig-2001-20261220    gcc-14.4.0
sh           randconfig-2002-20261220    gcc-16.2.0
sh           randconfig-2003-20261220    gcc-16.2.0
sh           randconfig-2004-20261220    gcc-12.5.0
sh           randconfig-2005-20261220    gcc-10.5.0
sh           randconfig-2006-20261220    gcc-16.2.0
sh           randconfig-2007-20261220    gcc-10.5.0
sh           randconfig-2200-20261220    gcc-14.4.0 smatch
sh          randconfig-r2311-20261220    gcc-15.3.0 sparse
sh           sh7724_generic_defconfig    gcc-16.2.0
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261220    gcc-16.2.0
sparc        randconfig-2001-20261220    gcc-8.5.0
sparc        randconfig-2002-20261220    gcc-8.5.0
sparc        randconfig-2003-20261220    gcc-8.5.0
sparc        randconfig-2200-20261220    gcc-14.4.0 smatch
sparc       randconfig-r2111-20261220    gcc-8.5.0  cocci
sparc       randconfig-r2310-20261220    gcc-13.5.0 sparse
sparc64                     defconfig    clang-24
sparc64      randconfig-2000-20261220    clang-20
sparc64      randconfig-2001-20261220    gcc-15.3.0
sparc64      randconfig-2002-20261220    clang-24
sparc64      randconfig-2003-20261220    clang-24
sparc64      randconfig-2200-20261220    gcc-8.5.0  smatch
um                          defconfig    clang-24
um                     i386_defconfig    gcc-14
um           randconfig-2000-20261220    gcc-13
um           randconfig-2001-20261220    clang-23
um           randconfig-2002-20261220    gcc-14
um           randconfig-2003-20261220    clang-24
um           randconfig-2200-20261220    clang-24   smatch
um                   x86_64_defconfig    clang-24
x86_64                      defconfig    gcc-14
x86_64       randconfig-2000-20261220    gcc-14
x86_64       randconfig-2001-20261220    gcc-14
x86_64       randconfig-2002-20261220    gcc-14
x86_64       randconfig-2003-20261220    gcc-14
x86_64       randconfig-2004-20261220    gcc-14
x86_64       randconfig-2005-20261220    gcc-14
x86_64       randconfig-2006-20261220    gcc-14
x86_64       randconfig-2007-20261220    gcc-14
x86_64       randconfig-2008-20261220    clang-23
x86_64       randconfig-2009-20261220    clang-23
x86_64       randconfig-2010-20261220    clang-23
x86_64       randconfig-2011-20261220    clang-23
x86_64       randconfig-2100-20261220    gcc-14     cocci
x86_64       randconfig-2101-20261220    gcc-14     cocci
x86_64       randconfig-2102-20261220    gcc-14     cocci
x86_64       randconfig-2103-20261220    gcc-14     cocci
x86_64       randconfig-2104-20261220    clang-23   cocci
x86_64       randconfig-2105-20261220    clang-23   cocci
x86_64       randconfig-2200-20261220    gcc-14     smatch
x86_64       randconfig-2300-20261220    gcc-14     sparse
x86_64       randconfig-2301-20261220    clang-23   sparse
x86_64       randconfig-2302-20261220    clang-23   sparse
x86_64      randconfig-r2107-20261220    gcc-14     cocci
x86_64      randconfig-r2109-20261220    clang-23   cocci
xtensa       randconfig-2000-20261220    gcc-8.5.0
xtensa       randconfig-2001-20261220    gcc-16.2.0
xtensa       randconfig-2002-20261220    gcc-8.5.0
xtensa       randconfig-2003-20261220    gcc-16.2.0
xtensa       randconfig-2200-20261220    gcc-16.2.0 smatch

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
