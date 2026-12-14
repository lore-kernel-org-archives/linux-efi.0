Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292753;
	b=t+MRD+ImNWxp15qoZkN1YCQbIV4N8hLeQayypEuHRM8miBFDmMAFEEofE1OpmwTI2I8g
	 SwwCFoNWjbEUnWY0mVmVqgCzdIwJqu5mIIXralohykRjZhNnNf28G05f2tD2YGX4hIN9S
	 hQYgBF9yuX1ULpzGlpXcIV6f35dSbRX2TrXmeAnw72Tg2ozX8ejrExuXqrs/tOkqfJ/u6
	 S1zKZRq1J1l+ZNOvyoStFJNxMbcLlMysjmSmrEa6CTJxW5i91PbKQT1d1sW35YuMBTyx+
	 NvcjNpubWfT9Z6WM27709sEHGPmpbxOrpVxLXjXTZK4dRcySfEbQCAQoTgNpIjn25NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292753;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Qyh4Jmo9DmqvrQkEVNuo4DJoNFtF208WBOVWB6rVSR8=;
	b=cHSskrU6CB4rhAW8rYlU/MYI0epZwRRqCc9VKp0zQjOmpkA4GgSMJz0ReU3UsMfkV+m0
	 1DEPdek/djTTtjzS/1oqEW0APiIn5FeURfcG0wNuyBckDHCHzgYjvq3rndswwbz5MXUxV
	 MM9zmyvB739FEXBq0mfbwkHMCROxXb4M3Ppb62cRns5O98qjUxMRDV0R+k3R+dDUpgTCX
	 o84JRLLjdvXZZceUmOl9VbKuZT7OLXjRzGrvV0s/cddq5NzrmMsNO9woJCaXbdcKaF84i
	 kRgIFkNgbTFBn/Q8NI4QgCRthzYnFn7w6Hi8yziUsVMqKIev131xSWIbV7FgTM3HhDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="cy4i/zvH";
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D41CF606A322
	for <linux-efi@vger.kernel.org>; Mon, 14 Dec 2026 23:59:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D41CF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cy4i/zvH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797292754; x=1828828754;
  h=date:from:to:cc:subject:message-id;
  bh=Qyh4Jmo9DmqvrQkEVNuo4DJoNFtF208WBOVWB6rVSR8=;
  b=cy4i/zvHG3DWZoM4qlYY/MSfUG38Y6RgPvvNBWPxqVTQJXyJPwRAuW9O
   Qku0X3EDmydErhPbWsTDgflfUvDaf6QOLOYGxNdDfdvg8WR34OE+FziBp
   6GKeyVvgfwj577LQpbTWw/1QXUlCSC3tRp+3c36pBXlRgmWKvQ7zQEYij
   uP4Y+VT0koarzUdLtsIVMJiX1gYMP0niGabR20O4XhFqQshY/jiWjSfhC
   hENsDxUAVFrTX70coLri7yZbUgw1eFjCFEpL/KfPbgvX41O3uoiIZ8SiA
   WuQpfzuAyzgimRkjv1zXxtWr8UYhNSETDpFZ+W52QejhzfiF57iyF64hr
   g==;
X-CSE-ConnectionGUID: 2R9O96eCTKiDvH3o2AFGQw==
X-CSE-MsgGUID: VLdVWa5JQUaXGkYBbmN2pg==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6283226"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6283226"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 15:59:11 -0800
X-CSE-ConnectionGUID: bKnA6tJ2SZeMZShj4KDH6Q==
X-CSE-MsgGUID: EVaqDDzYRV+pnEXlgGaqNg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="18794127"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa013.fm.intel.com with ESMTP; 14 Dec 2026 15:59:09 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdFwg-00000000HyI-3KWA;
	Mon, 14 Dec 2026 23:59:06 +0000
Date: Tue, 15 Dec 2026 07:58:32 +0800
From: kernel test robot <lkp@intel.com>
To: Ard Biesheuvel <ardb@kernel.org>
Cc: linux-efi@vger.kernel.org
Subject: [efi:efi-zboot-metadata] BUILD SUCCESS
 7136b29d3abc333755fc8127fcf118f2bd173b7d
Message-ID: <20261215075832.4IAV8uHt-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/efi/efi.git efi-zboot-metadata
branch HEAD: 7136b29d3abc333755fc8127fcf118f2bd173b7d  efi/zboot: Expose in-memory payload size in header

elapsed time: 2955m

configs tested: 217
configs skipped: 2

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                       defconfig    gcc-16.2.0
alpha        randconfig-2000-20261212    gcc-8.5.0
alpha        randconfig-2001-20261212    gcc-14.4.0
alpha        randconfig-2200-20261212    gcc-10.5.0 smatch
arc              axs103_smp_defconfig    gcc-16.2.0
arc                         defconfig    gcc-16.2.0
arc          randconfig-2000-20261212    gcc-8.5.0
arc          randconfig-2001-20261212    gcc-10.5.0
arc          randconfig-2002-20261212    gcc-8.5.0
arc          randconfig-2003-20261212    gcc-14.4.0
arc          randconfig-2004-20261212    gcc-8.5.0
arc          randconfig-2005-20261212    gcc-14.4.0
arc          randconfig-2006-20261212    gcc-16.2.0
arc          randconfig-2007-20261212    gcc-14.4.0
arc          randconfig-2200-20261212    gcc-8.5.0  smatch
arc         randconfig-r2302-20261213    gcc-8.5.0  sparse
arm             davinci_all_defconfig    clang-24
arm                         defconfig    clang-20
arm                    dove_defconfig    gcc-16.2.0
arm          randconfig-2000-20261212    clang-17
arm          randconfig-2001-20261212    clang-17
arm          randconfig-2002-20261212    clang-17
arm          randconfig-2003-20261212    gcc-16.2.0
arm          randconfig-2004-20261212    gcc-10.5.0
arm          randconfig-2005-20261212    clang-23
arm          randconfig-2006-20261212    gcc-8.5.0
arm          randconfig-2200-20261212    clang-24   smatch
arm         randconfig-r2109-20261212    gcc-10.5.0 cocci
arm         randconfig-r2300-20261213    gcc-12.5.0 sparse
arm64                       defconfig    gcc-16.2.0
arm64        randconfig-2000-20261212    clang-24
arm64        randconfig-2001-20261212    gcc-9.5.0
arm64        randconfig-2002-20261212    gcc-15.3.0
arm64        randconfig-2003-20261212    gcc-9.5.0
arm64        randconfig-2004-20261212    gcc-15.3.0
arm64        randconfig-2005-20261212    gcc-13.5.0
arm64        randconfig-2006-20261212    gcc-11.5.0
arm64        randconfig-2200-20261212    gcc-8.5.0  smatch
arm64       randconfig-r2102-20261212    gcc-8.5.0  cocci
csky                        defconfig    gcc-16.2.0
csky         randconfig-2000-20261212    gcc-16.2.0
csky         randconfig-2000-20261213    gcc-13.5.0
csky         randconfig-2001-20261212    gcc-10.5.0
csky         randconfig-2001-20261213    gcc-11.5.0
csky         randconfig-2002-20261212    gcc-16.2.0
csky         randconfig-2003-20261212    gcc-14.4.0
csky         randconfig-2200-20261212    gcc-10.5.0 smatch
csky        randconfig-r2111-20261212    gcc-16.2.0 cocci
hexagon                     defconfig    clang-22
hexagon      randconfig-2000-20261212    clang-24
hexagon      randconfig-2000-20261213    clang-24
hexagon      randconfig-2001-20261212    clang-24
hexagon      randconfig-2001-20261213    clang-24
hexagon      randconfig-2002-20261212    clang-24
hexagon      randconfig-2003-20261212    clang-17
hexagon      randconfig-2200-20261212    clang-24   smatch
hexagon     randconfig-r2106-20261212    clang-24   cocci
hexagon     randconfig-r2108-20261212    clang-24   cocci
i386                        defconfig    clang-23
i386         randconfig-2000-20261212    clang-23
i386         randconfig-2001-20261212    gcc-14
i386         randconfig-2002-20261212    clang-23
i386         randconfig-2003-20261212    gcc-14
i386         randconfig-2004-20261212    gcc-14
i386         randconfig-2005-20261212    clang-23
i386         randconfig-2100-20261212    gcc-14     cocci
i386         randconfig-2101-20261212    clang-23   cocci
i386         randconfig-2102-20261212    clang-23   cocci
i386         randconfig-2103-20261212    gcc-14     cocci
i386         randconfig-2104-20261212    gcc-14     cocci
i386         randconfig-2105-20261212    clang-23   cocci
i386         randconfig-2200-20261212    gcc-14     smatch
i386         randconfig-2300-20261212    gcc-14     sparse
i386         randconfig-2301-20261212    clang-23   sparse
i386         randconfig-2302-20261212    clang-23   sparse
i386        randconfig-r2304-20261212    gcc-14     sparse
loongarch                   defconfig    clang-22
loongarch    randconfig-2000-20261212    gcc-16.2.0
loongarch    randconfig-2001-20261212    gcc-13.5.0
loongarch    randconfig-2002-20261212    gcc-15.3.0
loongarch    randconfig-2003-20261212    clang-20
loongarch    randconfig-2200-20261212    clang-24   smatch
loongarch   randconfig-r2309-20261212    clang-24   sparse
m68k                        defconfig    gcc-16.2.0
m68k                m5272c3_defconfig    gcc-16.2.0
m68k         randconfig-2000-20261212    gcc-13.5.0
m68k         randconfig-2001-20261212    gcc-11.5.0
m68k         randconfig-2200-20261212    gcc-15.3.0 smatch
m68k        randconfig-r2301-20261213    gcc-13.5.0 sparse
m68k        randconfig-r2308-20261212    gcc-10.5.0 sparse
m68k                stmark2_defconfig    gcc-16.2.0
microblaze               alldefconfig    gcc-16.2.0
microblaze                  defconfig    gcc-16.2.0
microblaze   randconfig-2000-20261212    gcc-12.5.0
microblaze   randconfig-2001-20261212    gcc-8.5.0
microblaze   randconfig-2200-20261212    gcc-8.5.0  smatch
microblaze  randconfig-r2110-20261212    gcc-8.5.0  cocci
microblaze  randconfig-r2307-20261212    gcc-16.2.0 sparse
mips         randconfig-2000-20261212    clang-17
mips         randconfig-2001-20261212    clang-24
mips         randconfig-2002-20261212    gcc-14.4.0
mips         randconfig-2200-20261212    clang-19   smatch
mips        randconfig-r2100-20261212    clang-24   cocci
nios2                       defconfig    gcc-11.5.0
nios2        randconfig-2000-20261212    gcc-11.5.0
nios2        randconfig-2001-20261212    gcc-11.5.0
nios2        randconfig-2002-20261212    gcc-11.5.0
nios2        randconfig-2003-20261212    gcc-10.5.0
nios2        randconfig-2200-20261212    gcc-10.5.0 smatch
nios2       randconfig-r2306-20261212    gcc-11.5.0 sparse
nios2       randconfig-r2310-20261212    gcc-8.5.0  sparse
openrisc                    defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261212    gcc-16.2.0
openrisc     randconfig-2001-20261212    gcc-10.5.0
openrisc     randconfig-2002-20261212    gcc-16.2.0
openrisc     randconfig-2200-20261212    gcc-14.4.0 smatch
openrisc         simple_smp_defconfig    gcc-16.2.0
parisc                      defconfig    gcc-16.2.0
parisc       randconfig-2000-20261212    gcc-10.5.0
parisc       randconfig-2001-20261212    gcc-8.5.0
parisc       randconfig-2002-20261212    gcc-10.5.0
parisc       randconfig-2003-20261212    gcc-16.2.0
parisc       randconfig-2200-20261212    gcc-12.5.0 smatch
parisc      randconfig-r2305-20261213    gcc-8.5.0  sparse
parisc      randconfig-r2311-20261212    gcc-8.5.0  sparse
parisc64                    defconfig    gcc-16.2.0
powerpc      randconfig-2000-20261212    clang-20
powerpc      randconfig-2001-20261212    clang-24
powerpc      randconfig-2002-20261212    gcc-8.5.0
powerpc      randconfig-2003-20261212    gcc-8.5.0
powerpc      randconfig-2004-20261212    gcc-8.5.0
powerpc      randconfig-2200-20261212    gcc-8.5.0  smatch
powerpc     randconfig-r2101-20261212    clang-17   cocci
powerpc     randconfig-r2105-20261212    gcc-9.5.0  cocci
powerpc     randconfig-r2300-20261212    gcc-13.5.0 sparse
powerpc64    randconfig-2000-20261212    gcc-11.5.0
powerpc64    randconfig-2001-20261212    gcc-10.5.0
powerpc64    randconfig-2002-20261212    gcc-8.5.0
powerpc64    randconfig-2003-20261212    clang-20
powerpc64    randconfig-2004-20261212    gcc-11.5.0
powerpc64    randconfig-2200-20261212    gcc-8.5.0  smatch
riscv                       defconfig    clang-19
riscv        randconfig-2000-20261212    gcc-8.5.0
riscv        randconfig-2001-20261212    clang-18
riscv        randconfig-2002-20261212    clang-17
riscv        randconfig-2003-20261212    gcc-11.5.0
riscv        randconfig-2004-20261212    clang-24
riscv        randconfig-2005-20261212    gcc-8.5.0
riscv        randconfig-2006-20261212    gcc-13.5.0
riscv        randconfig-2007-20261212    gcc-11.5.0
riscv        randconfig-2200-20261212    gcc-15.3.0 smatch
riscv       randconfig-r2303-20261213    clang-24   sparse
riscv       randconfig-r2305-20261212    gcc-11.5.0 sparse
s390                        defconfig    clang-23
s390         randconfig-2000-20261212    clang-20
s390         randconfig-2001-20261212    gcc-15.3.0
s390         randconfig-2002-20261212    gcc-13.5.0
s390         randconfig-2003-20261212    clang-24
s390         randconfig-2004-20261212    gcc-13.5.0
s390         randconfig-2005-20261212    gcc-11.5.0
s390         randconfig-2006-20261212    gcc-9.5.0
s390         randconfig-2007-20261212    gcc-8.5.0
s390         randconfig-2200-20261212    clang-17   smatch
sh                          defconfig    gcc-16.2.0
sh           randconfig-2000-20261212    gcc-16.2.0
sh           randconfig-2001-20261212    gcc-10.5.0
sh           randconfig-2002-20261212    gcc-12.5.0
sh           randconfig-2003-20261212    gcc-14.4.0
sh           randconfig-2004-20261212    gcc-16.2.0
sh           randconfig-2005-20261212    gcc-10.5.0
sh           randconfig-2006-20261212    gcc-16.2.0
sh           randconfig-2007-20261212    gcc-16.2.0
sh           randconfig-2200-20261212    gcc-10.5.0 smatch
sh          randconfig-r2304-20261213    gcc-15.3.0 sparse
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261212    gcc-16.2.0
sparc        randconfig-2001-20261212    gcc-8.5.0
sparc        randconfig-2002-20261212    gcc-16.2.0
sparc        randconfig-2003-20261212    gcc-16.2.0
sparc        randconfig-2200-20261212    gcc-16.2.0 smatch
sparc       randconfig-r2302-20261212    gcc-14.4.0 sparse
sparc64                     defconfig    clang-24
sparc64      randconfig-2000-20261212    gcc-8.5.0
sparc64      randconfig-2001-20261212    gcc-11.5.0
sparc64      randconfig-2002-20261212    gcc-13.5.0
sparc64      randconfig-2003-20261212    clang-24
sparc64      randconfig-2200-20261212    clang-24   smatch
sparc64     randconfig-r2103-20261212    gcc-15.3.0 cocci
um                          defconfig    clang-24
um                     i386_defconfig    gcc-14
um           randconfig-2000-20261212    clang-24
um           randconfig-2001-20261212    clang-17
um           randconfig-2002-20261212    gcc-14
um           randconfig-2003-20261212    clang-24
um           randconfig-2200-20261212    clang-24   smatch
um          randconfig-r2107-20261212    gcc-14     cocci
um                   x86_64_defconfig    clang-24
x86_64                      defconfig    gcc-14
x86_64       randconfig-2100-20261212    clang-23   cocci
x86_64       randconfig-2101-20261212    clang-23   cocci
x86_64       randconfig-2102-20261212    clang-23   cocci
x86_64       randconfig-2103-20261212    gcc-14     cocci
x86_64       randconfig-2104-20261212    clang-23   cocci
x86_64       randconfig-2105-20261212    gcc-14     cocci
x86_64       randconfig-2200-20261212    clang-23   smatch
x86_64       randconfig-2300-20261212    gcc-14     sparse
x86_64       randconfig-2301-20261212    clang-23   sparse
x86_64       randconfig-2302-20261212    gcc-13     sparse
x86_64      randconfig-r2104-20261212    gcc-14     cocci
x86_64      randconfig-r2301-20261212    gcc-14     sparse
xtensa       randconfig-2000-20261212    gcc-14.4.0
xtensa       randconfig-2000-20261213    gcc-8.5.0
xtensa       randconfig-2001-20261213    gcc-13.5.0
xtensa       randconfig-2002-20261212    gcc-14.4.0
xtensa       randconfig-2003-20261212    gcc-16.2.0
xtensa       randconfig-2200-20261212    gcc-8.5.0  smatch
xtensa            xip_kc705_defconfig    gcc-16.2.0

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
