Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292752;
	b=QjclRK4MniNhbxy/BWTc8vY7exP10n89z5Xj8i+9xyVUfJ2AB9hHFRl/djOatDr3qrqj
	 nRZdTamH0XoWCoLR8T+xiDm3pZs2VZDkF82/rl1FBIL8UeIGFzO/duytytiqtnlNk5qiX
	 YK6Rh1x827UVmUgCNjC+O0WIVAKexRBqkV5J8VuabFacdioma3efm54pwKH7Gsy9cuIPS
	 sXDwD+RulOYAzOkqfSySA7OlNF3qziCFtQs7Hp6LzWJ4VurPHG/vMSv5PvkV5VYW3o6ES
	 8P1XS+JwQ6dHFch0nkke1tjvbbLrfeVd9jZx6vPs4cKh3ObtyI9mT5H++haFbPmBjFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292752;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=FbQEsQWrfolu/uGMCFI9we/M2cDw4UC+kbOxelPsV6k=;
	b=f+tsHay5oQDKYBz07CH48HNToY/94GN3yXLOGUdO2wa6anxJG+eL0mAqQBPC+Yv7gI9o
	 bM6h6JOkxIiKquoQCcApAClwfOSn9IspTtyodKtPYbmoZL5pWHH6+biFJV1tDtmjvO+3Z
	 g5CsfOi2R/376H5Ro4Tv6Y9IDwQMKqn9xVOHvsDhl6qOhQgID9V4IuLB8Poowjd2caReY
	 a3g7uPP5TABsNXeuKWuQHjdn3MqXyrPXfH3y58QnVA8UQ8wOSxmcwMradm2Se6W+PVpmu
	 eb4AbVquWy0CEXqnj1vGEbyi8aTiCWDgS3mvWMLnD2Owh96JigY3xhc2PJ1ytnhIvwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Jx+gerCf;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE5FA606A31D
	for <linux-efi@vger.kernel.org>; Mon, 14 Dec 2026 23:59:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE5FA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Jx+gerCf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797292752; x=1828828752;
  h=date:from:to:cc:subject:message-id;
  bh=FbQEsQWrfolu/uGMCFI9we/M2cDw4UC+kbOxelPsV6k=;
  b=Jx+gerCfiO3DLDpThvphs5XT7zSBxkG3VZmR+q4PAwz/BYRbEONaiQF4
   lVWsshmtnM6ZiKcBUPyqpUAEGQ2xsXKGVktnZLNRvhpMEfebo/ARtOzIA
   /48TBI9YrhNv/TdA7u1l8Wt4I67Iw8vpJObhEQV5NRQUnF0nC2hug0VjB
   9LZtCYlFcBftJT67lexptSoH2wUwgA00mJpoujkMDaZq615wM8dQjd1sW
   x2uTev/fQDF62RwfBHVw7AIZvHCQYaKRpxn8U8+4+HpYZEvunQJ7KA9l3
   tx/Ab1QolQw7YBPSOo3lBoPzfmwmSDkwQ6PKW1sfYVZs7CgjwfFW+85tD
   Q==;
X-CSE-ConnectionGUID: FQ5KWB9AQTyWCDMwMfP2AA==
X-CSE-MsgGUID: BA19/oVYQn6QD2nfBjO0Hw==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6283224"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6283224"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 15:59:11 -0800
X-CSE-ConnectionGUID: vr04NC16RDWD+EE1It6LRQ==
X-CSE-MsgGUID: 5QcTDBEPRMWOLS/hHah/Pw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="18794125"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa013.fm.intel.com with ESMTP; 14 Dec 2026 15:59:09 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdFwg-00000000HyK-3OKq;
	Mon, 14 Dec 2026 23:59:06 +0000
Date: Tue, 15 Dec 2026 07:58:36 +0800
From: kernel test robot <lkp@intel.com>
To: Ard Biesheuvel <ardb@kernel.org>
Cc: linux-efi@vger.kernel.org
Subject: [efi:next] BUILD SUCCESS
 bf45478d6734ba1befc8c442560df9853d2a452b
Message-ID: <20261215075836.3zmPgWyR-lkp@intel.com>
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
branch HEAD: bf45478d6734ba1befc8c442560df9853d2a452b  efistub/x86: Use struct_size() in preserve_pci_rom_image()

elapsed time: 2955m

configs tested: 223
configs skipped: 2

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                       defconfig    gcc-16.2.0
alpha        randconfig-2000-20261212    gcc-8.5.0
alpha        randconfig-2001-20261212    gcc-14.4.0
alpha        randconfig-2200-20261212    gcc-10.5.0 smatch
alpha       randconfig-r2102-20261212    gcc-16.2.0 cocci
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
arc         randconfig-r2309-20261212    gcc-8.5.0  sparse
arm                 axm55xx_defconfig    clang-21
arm                         defconfig    clang-20
arm                  pxa3xx_defconfig    clang-17
arm          randconfig-2000-20261212    clang-17
arm          randconfig-2001-20261212    clang-17
arm          randconfig-2002-20261212    clang-17
arm          randconfig-2003-20261212    gcc-16.2.0
arm          randconfig-2004-20261212    gcc-10.5.0
arm          randconfig-2005-20261212    clang-23
arm          randconfig-2006-20261212    gcc-8.5.0
arm          randconfig-2200-20261212    clang-24   smatch
arm         randconfig-r2304-20261213    clang-17   sparse
arm                 vf610m4_defconfig    gcc-16.2.0
arm64                       defconfig    gcc-16.2.0
arm64        randconfig-2000-20261212    clang-24
arm64        randconfig-2001-20261212    gcc-9.5.0
arm64        randconfig-2002-20261212    gcc-15.3.0
arm64        randconfig-2003-20261212    gcc-9.5.0
arm64        randconfig-2004-20261212    gcc-15.3.0
arm64        randconfig-2005-20261212    gcc-13.5.0
arm64        randconfig-2006-20261212    gcc-11.5.0
arm64        randconfig-2200-20261212    gcc-8.5.0  smatch
arm64       randconfig-r2301-20261213    gcc-8.5.0  sparse
csky                        defconfig    gcc-16.2.0
csky         randconfig-2000-20261212    gcc-16.2.0
csky         randconfig-2000-20261213    gcc-13.5.0
csky         randconfig-2001-20261212    gcc-10.5.0
csky         randconfig-2001-20261213    gcc-11.5.0
csky         randconfig-2002-20261212    gcc-16.2.0
csky         randconfig-2003-20261212    gcc-14.4.0
csky         randconfig-2200-20261212    gcc-10.5.0 smatch
csky        randconfig-r2307-20261212    gcc-13.5.0 sparse
hexagon                     defconfig    clang-22
hexagon      randconfig-2000-20261212    clang-24
hexagon      randconfig-2000-20261213    clang-24
hexagon      randconfig-2001-20261212    clang-24
hexagon      randconfig-2001-20261213    clang-24
hexagon      randconfig-2002-20261212    clang-24
hexagon      randconfig-2003-20261212    clang-17
hexagon      randconfig-2200-20261212    clang-24   smatch
hexagon     randconfig-r2108-20261212    clang-24   cocci
hexagon     randconfig-r2300-20261213    clang-24   sparse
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
i386        randconfig-r2302-20261212    gcc-14     sparse
i386        randconfig-r2308-20261212    clang-23   sparse
loongarch                   defconfig    clang-22
loongarch    randconfig-2000-20261212    gcc-16.2.0
loongarch    randconfig-2001-20261212    gcc-13.5.0
loongarch    randconfig-2002-20261212    gcc-15.3.0
loongarch    randconfig-2003-20261212    clang-20
loongarch    randconfig-2200-20261212    clang-24   smatch
loongarch   randconfig-r2101-20261212    clang-18   cocci
m68k                        defconfig    gcc-16.2.0
m68k         randconfig-2000-20261212    gcc-13.5.0
m68k         randconfig-2001-20261212    gcc-11.5.0
m68k         randconfig-2200-20261212    gcc-15.3.0 smatch
microblaze                  defconfig    gcc-16.2.0
microblaze   randconfig-2000-20261212    gcc-12.5.0
microblaze   randconfig-2001-20261212    gcc-8.5.0
microblaze   randconfig-2200-20261212    gcc-8.5.0  smatch
mips         randconfig-2000-20261212    clang-17
mips         randconfig-2001-20261212    clang-24
mips         randconfig-2002-20261212    gcc-14.4.0
mips         randconfig-2200-20261212    clang-19   smatch
mips        randconfig-r2100-20261212    clang-24   cocci
mips        randconfig-r2109-20261212    gcc-9.5.0  cocci
mips        randconfig-r2302-20261213    gcc-16.2.0 sparse
mips        randconfig-r2305-20261213    gcc-8.5.0  sparse
nios2                       defconfig    gcc-11.5.0
nios2        randconfig-2000-20261212    gcc-11.5.0
nios2        randconfig-2001-20261212    gcc-11.5.0
nios2        randconfig-2002-20261212    gcc-11.5.0
nios2        randconfig-2003-20261212    gcc-10.5.0
nios2        randconfig-2200-20261212    gcc-10.5.0 smatch
nios2       randconfig-r2306-20261212    gcc-11.5.0 sparse
openrisc                    defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261212    gcc-16.2.0
openrisc     randconfig-2001-20261212    gcc-10.5.0
openrisc     randconfig-2002-20261212    gcc-16.2.0
openrisc     randconfig-2200-20261212    gcc-14.4.0 smatch
openrisc    randconfig-r2103-20261212    gcc-9.5.0  cocci
openrisc    randconfig-r2111-20261212    gcc-14.4.0 cocci
openrisc    randconfig-r2303-20261212    gcc-15.3.0 sparse
openrisc    randconfig-r2304-20261212    gcc-9.5.0  sparse
parisc                      defconfig    gcc-16.2.0
parisc       randconfig-2000-20261212    gcc-10.5.0
parisc       randconfig-2001-20261212    gcc-8.5.0
parisc       randconfig-2002-20261212    gcc-10.5.0
parisc       randconfig-2003-20261212    gcc-16.2.0
parisc       randconfig-2200-20261212    gcc-12.5.0 smatch
parisc      randconfig-r2303-20261213    gcc-12.5.0 sparse
parisc64                    defconfig    gcc-16.2.0
powerpc      randconfig-2000-20261212    clang-20
powerpc      randconfig-2001-20261212    clang-24
powerpc      randconfig-2002-20261212    gcc-8.5.0
powerpc      randconfig-2003-20261212    gcc-8.5.0
powerpc      randconfig-2004-20261212    gcc-8.5.0
powerpc      randconfig-2200-20261212    gcc-8.5.0  smatch
powerpc64    randconfig-2000-20261212    gcc-11.5.0
powerpc64    randconfig-2001-20261212    gcc-10.5.0
powerpc64    randconfig-2002-20261212    gcc-8.5.0
powerpc64    randconfig-2003-20261212    clang-20
powerpc64    randconfig-2004-20261212    gcc-11.5.0
powerpc64    randconfig-2200-20261212    gcc-8.5.0  smatch
powerpc64   randconfig-r2301-20261212    clang-24   sparse
powerpc64   randconfig-r2310-20261212    clang-17   sparse
powerpc64   randconfig-r2311-20261212    gcc-10.5.0 sparse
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
riscv       randconfig-r2106-20261212    clang-24   cocci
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
s390               zfcpdump_defconfig    clang-24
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
sh          randconfig-r2104-20261212    gcc-16.2.0 cocci
sh                   se7750_defconfig    gcc-16.2.0
sh                    shmin_defconfig    gcc-16.2.0
sparc                    alldefconfig    gcc-16.2.0
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261212    gcc-16.2.0
sparc        randconfig-2001-20261212    gcc-8.5.0
sparc        randconfig-2002-20261212    gcc-16.2.0
sparc        randconfig-2003-20261212    gcc-16.2.0
sparc        randconfig-2200-20261212    gcc-16.2.0 smatch
sparc64                     defconfig    clang-24
sparc64      randconfig-2000-20261212    gcc-8.5.0
sparc64      randconfig-2001-20261212    gcc-11.5.0
sparc64      randconfig-2002-20261212    gcc-13.5.0
sparc64      randconfig-2003-20261212    clang-24
sparc64      randconfig-2200-20261212    clang-24   smatch
um                          defconfig    clang-24
um                     i386_defconfig    gcc-14
um           randconfig-2000-20261212    clang-24
um           randconfig-2001-20261212    clang-17
um           randconfig-2002-20261212    gcc-14
um           randconfig-2003-20261212    clang-24
um           randconfig-2200-20261212    clang-24   smatch
um          randconfig-r2300-20261212    clang-24   sparse
um                   x86_64_defconfig    clang-24
x86_64                      defconfig    gcc-14
x86_64       randconfig-2006-20261212    clang-23
x86_64       randconfig-2007-20261212    clang-23
x86_64       randconfig-2008-20261212    gcc-14
x86_64       randconfig-2009-20261212    gcc-14
x86_64       randconfig-2010-20261212    clang-23
x86_64       randconfig-2011-20261212    gcc-14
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
x86_64      randconfig-r2107-20261212    gcc-14     cocci
xtensa                  iss_defconfig    gcc-16.2.0
xtensa       randconfig-2000-20261212    gcc-14.4.0
xtensa       randconfig-2000-20261213    gcc-8.5.0
xtensa       randconfig-2001-20261213    gcc-13.5.0
xtensa       randconfig-2002-20261212    gcc-14.4.0
xtensa       randconfig-2003-20261212    gcc-16.2.0
xtensa       randconfig-2200-20261212    gcc-8.5.0  smatch
xtensa      randconfig-r2105-20261212    gcc-8.5.0  cocci
xtensa      randconfig-r2110-20261212    gcc-16.2.0 cocci

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
