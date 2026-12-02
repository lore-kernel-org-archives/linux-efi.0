Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796183513;
	b=RVVaUGA9BUdIHWbDDBKs/4D9J8mNCfuBenFX0TigNRiCANK941iwyZcZ7rMktP+nR19n
	 deyt0iXHk+ZMeqyv+6eW7EBjDOTT8+yz+ASqZ/4dufZQyXEuncpTGAbyJAndVkZdgrCLD
	 6NW/u7RzYx1qxits3Se3xOvkmO5YmVAUjS5GR9FPwtv2ftvEx4N1nsOBggBLHPsH8/+WZ
	 Jf4NinsPZSwP6D3UmZOE+OF4PpWNLAIRZU/hPnrTYEsagaBhZ99T9uV8TpGRKtghQdtg6
	 tUFs82U9hpK5FIp1lSH1p2oJ1uLPTIH8QnUjZfNzioOgaMj4qYfwDyT9++V0ofohJug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796183513;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=DiXILaAhC/m6TjkOowoh4gy/S7tqZ01M7sUsA26UvMY=;
	b=LrkDPAd/jtlBQ+fCT/t4vX7fufcLAgXkNjVZfgYJXCvAtnVgT2teeEUeaEuSVsMdyAqg
	 D34B3oGP704FlXAYTLsOvUmP3KpR2tnLJvcSpfhG4kspd7d8AgzqQc9jNsNUwuj4z/NZ2
	 oiodgPSk31gqPqQFEPxXD0LmmP1y2Lw17PprruVHAhWNulApY7/OaajkPQjISyHBEyoZN
	 ExTUSpyKfvmoWIH54N/aZQueC2LOZ1BepJWHstX3oMyM7bGrOCWbPSL/1mQ/0XBxPApf+
	 GhvoRl3c/mkBQrK8E6Io8C7Y9yl14oaRd26oQGtKHoIt4oFCsDpjRNSOy7GXjdHgQYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="Yluz/oP/";
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 813D5606A31A
	for <linux-efi@vger.kernel.org>; Wed,  2 Dec 2026 03:51:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 813D5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Yluz/oP/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796183512; x=1827719512;
  h=date:from:to:cc:subject:message-id;
  bh=DiXILaAhC/m6TjkOowoh4gy/S7tqZ01M7sUsA26UvMY=;
  b=Yluz/oP/dqEGJ7F5MvrA2qETQHqKZDK/NcATEY2ZTNOZLSOG0CzuLcSQ
   VbjkiXNzn+rfXpJYilfO9mk02MB/w5ZhG6F71nl5DS9XbivhscuKac4HF
   1j3r9Yji2QwMMZcgcBcbwJS21TAIPyqM5gU6nDJyhw4Ot0FTsMzz1Jz0F
   qhvAs3Zzc28nHABc6NdgclRMBj/PalJijJgV9LvXCAuT+ZmuxgJ3GWpxn
   rD9p2phWNXkn8dt/6LNBWuJ6fPodzesrsBkj5siZJQ869OZ7XL8sM0ZC2
   Jc0BgbJsUsn3TJSiseiqt4MQ6FPj3pgyPqCZhOS4XSlGHybj7K0Lr7He/
   w==;
X-CSE-ConnectionGUID: RP5WvwG/Q9ijzYhc0nCRaA==
X-CSE-MsgGUID: 6W87GbrSSI+jC710VxHM9w==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5160112"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5160112"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 19:51:52 -0800
X-CSE-ConnectionGUID: JwoMfcclQTW06wZ7tAnMig==
X-CSE-MsgGUID: cNjH/KblT4O6IRuNm+kgIw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13788735"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa009.fm.intel.com with ESMTP; 01 Dec 2026 19:51:49 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYbNj-00000001eSj-0kPH;
	Wed, 02 Dec 2026 03:51:47 +0000
Date: Wed, 02 Dec 2026 11:50:55 +0800
From: kernel test robot <lkp@intel.com>
To: Ard Biesheuvel <ardb@kernel.org>
Cc: linux-efi@vger.kernel.org
Subject: [efi:next] BUILD SUCCESS
 697ced232513751c6924629ef8765911e613fd1c
Message-ID: <20261202115055.NpHaogFg-lkp@intel.com>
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
branch HEAD: 697ced232513751c6924629ef8765911e613fd1c  efi/zboot: Expose in-memory payload size in header

elapsed time: 982m

configs tested: 513
configs skipped: 19

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261201    gcc-8.5.0
alpha                 randconfig-2001-20261201    gcc-8.5.0
alpha                 randconfig-2200-20261201    gcc-16.2.0 smatch
alpha                randconfig-r2100-20261201    clang-24   cocci
alpha                randconfig-r2100-20261201    gcc-12.5.0 cocci
alpha                randconfig-r2105-20261201    gcc-13.5.0 cocci
alpha                randconfig-r2107-20261201    gcc-8.5.0  cocci
alpha                randconfig-r2300-20261201    gcc-13.5.0 sparse
alpha                randconfig-r2301-20261201    clang-20   sparse
alpha                randconfig-r2306-20261201    gcc-8.5.0  sparse
alpha                randconfig-r2309-20261201    clang-17   sparse
alpha                randconfig-r2309-20261201    clang-24   sparse
alpha                randconfig-r2310-20261201    clang-17   sparse
arc                               allmodconfig    clang-24
arc                               allmodconfig    gcc-16.2.0
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arc                               allyesconfig    gcc-16.2.0
arc                       axs103_smp_defconfig    gcc-16.2.0
arc                                  defconfig    gcc-16.2.0
arc                   randconfig-1000-20261201    clang-24
arc                   randconfig-1000-20261202    gcc-12.5.0
arc                   randconfig-1001-20261201    clang-24
arc                   randconfig-1001-20261202    gcc-12.5.0
arc                   randconfig-2000-20261201    gcc-8.5.0
arc                   randconfig-2001-20261201    gcc-8.5.0
arc                   randconfig-2002-20261201    gcc-8.5.0
arc                   randconfig-2003-20261201    gcc-8.5.0
arc                   randconfig-2004-20261201    gcc-8.5.0
arc                   randconfig-2005-20261201    gcc-8.5.0
arc                  randconfig-r2105-20261201    clang-24   cocci
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                                  defconfig    gcc-16.2.0
arm                          nhk8815_defconfig    clang-24
arm                             qcom_defconfig    clang-20
arm                   randconfig-1000-20261201    clang-24
arm                   randconfig-1000-20261202    gcc-12.5.0
arm                   randconfig-1001-20261201    clang-24
arm                   randconfig-1001-20261202    gcc-12.5.0
arm                   randconfig-1002-20261201    clang-24
arm                   randconfig-1002-20261202    gcc-12.5.0
arm                   randconfig-1003-20261201    clang-24
arm                   randconfig-1003-20261202    gcc-12.5.0
arm                   randconfig-2000-20261201    gcc-10.5.0
arm                   randconfig-2001-20261201    gcc-10.5.0
arm                   randconfig-2002-20261201    gcc-10.5.0
arm                   randconfig-2200-20261201    clang-24   smatch
arm                  randconfig-r2100-20261201    gcc-13.5.0 cocci
arm                  randconfig-r2101-20261201    gcc-12.5.0 cocci
arm                  randconfig-r2103-20261201    clang-24   cocci
arm                  randconfig-r2109-20261201    gcc-8.5.0  cocci
arm                  randconfig-r2110-20261201    gcc-8.5.0  cocci
arm                  randconfig-r2303-20261201    gcc-10.5.0 sparse
arm                  randconfig-r2306-20261201    gcc-14.4.0 sparse
arm                  randconfig-r2308-20261201    clang-24   sparse
arm                         spear3xx_defconfig    clang-20
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-1000-20261201    gcc-16.2.0
arm64                 randconfig-1000-20261202    clang-20
arm64                 randconfig-1001-20261201    gcc-16.2.0
arm64                 randconfig-1001-20261202    clang-20
arm64                 randconfig-1002-20261201    gcc-16.2.0
arm64                 randconfig-1002-20261202    clang-20
arm64                 randconfig-1003-20261201    gcc-16.2.0
arm64                 randconfig-1003-20261202    clang-20
arm64                 randconfig-2000-20261201    gcc-10.5.0
arm64                 randconfig-2001-20261201    gcc-10.5.0
arm64                 randconfig-2002-20261201    gcc-10.5.0
arm64                 randconfig-2200-20261201    gcc-8.5.0  smatch
arm64                randconfig-r2103-20261201    gcc-13.5.0 cocci
arm64                randconfig-r2105-20261201    gcc-12.5.0 cocci
arm64                randconfig-r2109-20261201    gcc-9.5.0  cocci
arm64                randconfig-r2302-20261201    gcc-13.5.0 sparse
arm64                randconfig-r2304-20261201    gcc-14     sparse
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    clang-20
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-1000-20261201    gcc-16.2.0
csky                  randconfig-1000-20261202    clang-20
csky                  randconfig-1001-20261201    gcc-16.2.0
csky                  randconfig-1001-20261202    clang-20
csky                  randconfig-2000-20261201    clang-22
csky                  randconfig-2000-20261202    clang-24
csky                  randconfig-2001-20261201    clang-22
csky                  randconfig-2001-20261202    clang-24
csky                  randconfig-2200-20261201    gcc-16.2.0 smatch
csky                 randconfig-r2101-20261201    gcc-13.5.0 cocci
csky                 randconfig-r2103-20261201    gcc-16.2.0 cocci
csky                 randconfig-r2108-20261201    gcc-11.5.0 cocci
csky                 randconfig-r2109-20261201    gcc-8.5.0  cocci
csky                 randconfig-r2111-20261201    gcc-8.5.0  cocci
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-1000-20261201    gcc-9.5.0
hexagon               randconfig-1000-20261202    gcc-8.5.0
hexagon               randconfig-1001-20261201    gcc-9.5.0
hexagon               randconfig-1001-20261202    gcc-8.5.0
hexagon               randconfig-2000-20261201    clang-22
hexagon               randconfig-2000-20261202    clang-24
hexagon               randconfig-2001-20261201    clang-22
hexagon               randconfig-2001-20261202    clang-24
hexagon               randconfig-2200-20261201    clang-24   smatch
hexagon              randconfig-r2101-20261201    clang-24   cocci
hexagon              randconfig-r2108-20261201    gcc-9.5.0  cocci
hexagon              randconfig-r2302-20261201    clang-20   sparse
hexagon              randconfig-r2302-20261201    gcc-13.5.0 sparse
hexagon              randconfig-r2310-20261201    gcc-8.5.0  sparse
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386        buildonly-randconfig-1000-20261201    clang-22
i386        buildonly-randconfig-1000-20261202    gcc-14
i386        buildonly-randconfig-1001-20261201    clang-22
i386        buildonly-randconfig-1001-20261202    gcc-14
i386        buildonly-randconfig-1002-20261201    clang-22
i386        buildonly-randconfig-1002-20261202    gcc-14
i386        buildonly-randconfig-1003-20261201    clang-22
i386        buildonly-randconfig-1003-20261202    gcc-14
i386        buildonly-randconfig-1004-20261201    clang-22
i386        buildonly-randconfig-1004-20261202    gcc-14
i386        buildonly-randconfig-1005-20261201    clang-22
i386        buildonly-randconfig-1005-20261202    gcc-14
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-1000-20261201    clang-22
i386                  randconfig-1000-20261202    gcc-14
i386                  randconfig-1001-20261201    clang-22
i386                  randconfig-1001-20261202    gcc-14
i386                  randconfig-1002-20261201    clang-22
i386                  randconfig-1002-20261202    gcc-14
i386                  randconfig-1003-20261201    clang-22
i386                  randconfig-1003-20261202    gcc-14
i386                  randconfig-1004-20261201    clang-22
i386                  randconfig-1004-20261202    gcc-14
i386                  randconfig-1005-20261201    clang-22
i386                  randconfig-1005-20261202    gcc-14
i386                  randconfig-1006-20261201    clang-22
i386                  randconfig-1006-20261202    gcc-14
i386                  randconfig-2000-20261201    gcc-14
i386                  randconfig-2001-20261201    gcc-14
i386                  randconfig-2002-20261201    gcc-14
i386                  randconfig-2003-20261201    gcc-14
i386                  randconfig-2004-20261201    gcc-14
i386                  randconfig-2005-20261201    gcc-14
i386                  randconfig-2100-20261201    gcc-14     cocci
i386                  randconfig-2101-20261201    gcc-14     cocci
i386                  randconfig-2102-20261201    gcc-14     cocci
i386                  randconfig-2103-20261201    gcc-14     cocci
i386                  randconfig-2104-20261201    gcc-14     cocci
i386                  randconfig-2105-20261201    gcc-14     cocci
i386                  randconfig-2300-20261201    clang-22   sparse
i386                  randconfig-2301-20261201    clang-22   sparse
i386                  randconfig-2302-20261201    clang-22   sparse
i386                 randconfig-r2300-20261201    gcc-16.2.0 sparse
i386                 randconfig-r2305-20261201    gcc-14     sparse
i386                 randconfig-r2309-20261201    gcc-8.5.0  sparse
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-24
loongarch             randconfig-1000-20261201    gcc-9.5.0
loongarch             randconfig-1000-20261202    gcc-8.5.0
loongarch             randconfig-1001-20261201    gcc-9.5.0
loongarch             randconfig-1001-20261202    gcc-8.5.0
loongarch             randconfig-2000-20261201    gcc-16.2.0
loongarch             randconfig-2001-20261201    gcc-16.2.0
loongarch             randconfig-2200-20261201    clang-19   smatch
loongarch            randconfig-r2100-20261201    clang-24   cocci
loongarch            randconfig-r2100-20261201    gcc-11.5.0 cocci
loongarch            randconfig-r2100-20261201    gcc-16.2.0 cocci
loongarch            randconfig-r2103-20261201    clang-24   cocci
loongarch            randconfig-r2108-20261201    gcc-8.5.0  cocci
loongarch            randconfig-r2110-20261201    gcc-8.5.0  cocci
loongarch            randconfig-r2111-20261201    gcc-9.5.0  cocci
loongarch            randconfig-r2301-20261201    gcc-13.5.0 sparse
loongarch            randconfig-r2302-20261201    gcc-16.2.0 sparse
loongarch            randconfig-r2303-20261201    clang-20   sparse
loongarch            randconfig-r2307-20261201    clang-24   sparse
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                              allyesconfig    gcc-16.2.0
m68k                                 defconfig    clang-24
m68k                  randconfig-2000-20261201    gcc-8.5.0
m68k                  randconfig-2001-20261201    gcc-8.5.0
m68k                  randconfig-2200-20261201    gcc-9.5.0  smatch
m68k                 randconfig-r2103-20261201    gcc-16.2.0 cocci
m68k                 randconfig-r2109-20261201    gcc-8.5.0  cocci
m68k                 randconfig-r2110-20261201    gcc-16.2.0 cocci
m68k                 randconfig-r2307-20261201    gcc-14.4.0 sparse
m68k                 randconfig-r2310-20261201    clang-24   sparse
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
microblaze                       mmu_defconfig    gcc-16.2.0
microblaze            randconfig-2000-20261201    gcc-8.5.0
microblaze            randconfig-2001-20261201    gcc-8.5.0
microblaze            randconfig-2200-20261201    gcc-12.5.0 smatch
microblaze           randconfig-r2101-20261201    clang-24   cocci
microblaze           randconfig-r2107-20261201    gcc-16.2.0 cocci
microblaze           randconfig-r2110-20261201    gcc-9.5.0  cocci
microblaze           randconfig-r2111-20261201    gcc-8.5.0  cocci
microblaze           randconfig-r2300-20261201    gcc-10.5.0 sparse
microblaze           randconfig-r2301-20261201    gcc-10.5.0 sparse
microblaze           randconfig-r2302-20261201    gcc-10.5.0 sparse
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                        bmips_be_defconfig    gcc-16.2.0
mips                      cu1000-neo_defconfig    gcc-16.2.0
mips                      cu1830-neo_defconfig    clang-24
mips                      eyeq6lplus_defconfig    clang-24
mips                      loongson2k_defconfig    gcc-16.2.0
mips                           malta_defconfig    clang-24
mips                  randconfig-2000-20261201    gcc-16.2.0
mips                  randconfig-2001-20261201    gcc-16.2.0
mips                  randconfig-2002-20261201    gcc-16.2.0
mips                  randconfig-2200-20261201    clang-24   smatch
mips                 randconfig-r2104-20261201    clang-24   cocci
mips                 randconfig-r2106-20261201    gcc-9.5.0  cocci
mips                 randconfig-r2110-20261201    gcc-9.5.0  cocci
mips                 randconfig-r2111-20261201    gcc-16.2.0 cocci
mips                 randconfig-r2305-20261201    gcc-13.5.0 sparse
mips                 randconfig-r2306-20261201    clang-17   sparse
mips                 randconfig-r2310-20261201    gcc-8.5.0  sparse
mips                         vocore2_defconfig    clang-20
nios2                          10m50_defconfig    clang-20
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-24
nios2                 randconfig-1000-20261201    gcc-9.5.0
nios2                 randconfig-1000-20261202    gcc-8.5.0
nios2                 randconfig-1001-20261201    gcc-9.5.0
nios2                 randconfig-1001-20261202    gcc-8.5.0
nios2                 randconfig-2000-20261201    gcc-16.2.0
nios2                 randconfig-2001-20261201    gcc-16.2.0
nios2                 randconfig-2200-20261201    gcc-8.5.0  smatch
nios2                randconfig-r2100-20261201    clang-24   cocci
nios2                randconfig-r2104-20261201    gcc-11.5.0 cocci
nios2                randconfig-r2104-20261201    gcc-16.2.0 cocci
nios2                randconfig-r2108-20261201    gcc-8.5.0  cocci
nios2                randconfig-r2111-20261201    gcc-8.5.0  cocci
nios2                randconfig-r2307-20261201    gcc-11.5.0 sparse
nios2                randconfig-r2311-20261201    clang-24   sparse
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
openrisc                             defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261201    gcc-16.2.0
openrisc              randconfig-2001-20261201    gcc-16.2.0
openrisc              randconfig-2002-20261201    gcc-16.2.0
openrisc              randconfig-2200-20261201    gcc-16.2.0 smatch
openrisc             randconfig-r2102-20261201    clang-24   cocci
openrisc             randconfig-r2102-20261201    gcc-12.5.0 cocci
openrisc             randconfig-r2102-20261201    gcc-16.2.0 cocci
openrisc             randconfig-r2104-20261201    gcc-16.2.0 cocci
openrisc             randconfig-r2105-20261201    gcc-11.5.0 cocci
openrisc             randconfig-r2106-20261201    gcc-9.5.0  cocci
openrisc             randconfig-r2109-20261201    gcc-16.2.0 cocci
openrisc             randconfig-r2111-20261201    gcc-9.5.0  cocci
openrisc             randconfig-r2302-20261201    gcc-14     sparse
openrisc             randconfig-r2308-20261201    clang-17   sparse
openrisc             randconfig-r2310-20261201    gcc-14.4.0 sparse
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                               defconfig    gcc-16.2.0
parisc                randconfig-1000-20261202    gcc-11.5.0
parisc                randconfig-1001-20261202    gcc-11.5.0
parisc                randconfig-2000-20261201    gcc-16.2.0
parisc                randconfig-2001-20261201    gcc-16.2.0
parisc                randconfig-2200-20261201    gcc-10.5.0 smatch
parisc               randconfig-r2101-20261201    clang-24   cocci
parisc               randconfig-r2101-20261201    gcc-16.2.0 cocci
parisc               randconfig-r2108-20261201    gcc-8.5.0  cocci
parisc               randconfig-r2110-20261201    gcc-11.5.0 cocci
parisc               randconfig-r2303-20261201    gcc-13.5.0 sparse
parisc               randconfig-r2305-20261201    gcc-10.5.0 sparse
parisc               randconfig-r2305-20261201    gcc-13.5.0 sparse
parisc               randconfig-r2306-20261201    gcc-8.5.0  sparse
parisc64                             defconfig    clang-24
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc                      ksi8560_defconfig    clang-20
powerpc                  mpc837x_rdb_defconfig    clang-24
powerpc               randconfig-1000-20261202    gcc-11.5.0
powerpc               randconfig-1001-20261202    gcc-11.5.0
powerpc               randconfig-2000-20261201    clang-24
powerpc               randconfig-2001-20261201    clang-24
powerpc               randconfig-2002-20261201    clang-24
powerpc               randconfig-2200-20261201    gcc-13.5.0 smatch
powerpc              randconfig-r2101-20261201    gcc-16.2.0 cocci
powerpc              randconfig-r2106-20261201    gcc-8.5.0  cocci
powerpc              randconfig-r2107-20261201    gcc-11.5.0 cocci
powerpc              randconfig-r2110-20261201    gcc-8.5.0  cocci
powerpc              randconfig-r2311-20261201    gcc-8.5.0  sparse
powerpc64                         alldefconfig    clang-24
powerpc64             randconfig-1000-20261202    gcc-11.5.0
powerpc64             randconfig-1001-20261202    gcc-11.5.0
powerpc64             randconfig-2000-20261201    clang-24
powerpc64             randconfig-2001-20261201    clang-24
powerpc64             randconfig-2002-20261201    clang-24
powerpc64             randconfig-2200-20261201    gcc-15.3.0 smatch
powerpc64            randconfig-r2107-20261201    gcc-9.5.0  cocci
powerpc64            randconfig-r2108-20261201    gcc-8.5.0  cocci
powerpc64            randconfig-r2109-20261201    gcc-8.5.0  cocci
powerpc64            randconfig-r2300-20261201    gcc-13.5.0 sparse
powerpc64            randconfig-r2304-20261201    gcc-10.5.0 sparse
riscv                             alldefconfig    clang-20
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                 randconfig-1000-20261202    gcc-12.5.0
riscv                 randconfig-1001-20261202    gcc-12.5.0
riscv                 randconfig-2000-20261201    gcc-8.5.0
riscv                 randconfig-2001-20261201    gcc-8.5.0
riscv                 randconfig-2002-20261201    gcc-8.5.0
riscv                 randconfig-2003-20261201    gcc-8.5.0
riscv                 randconfig-2004-20261201    gcc-8.5.0
riscv                 randconfig-2005-20261201    gcc-8.5.0
riscv                 randconfig-2200-20261201    gcc-8.5.0  smatch
riscv                randconfig-r2102-20261201    clang-24   cocci
riscv                randconfig-r2104-20261201    gcc-13.5.0 cocci
riscv                randconfig-r2106-20261201    gcc-8.5.0  cocci
riscv                randconfig-r2107-20261201    gcc-8.5.0  cocci
riscv                randconfig-r2303-20261201    gcc-13.5.0 sparse
riscv                randconfig-r2304-20261201    clang-20   sparse
riscv                randconfig-r2304-20261201    gcc-13.5.0 sparse
riscv                randconfig-r2308-20261201    gcc-11.5.0 sparse
riscv                randconfig-r2308-20261201    gcc-14.4.0 sparse
riscv                randconfig-r2309-20261201    gcc-14.4.0 sparse
riscv                randconfig-r2309-20261201    gcc-8.5.0  sparse
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-1000-20261202    gcc-12.5.0
s390                  randconfig-1001-20261202    gcc-12.5.0
s390                  randconfig-2000-20261201    clang-24
s390                  randconfig-2001-20261201    clang-24
s390                  randconfig-2002-20261201    clang-24
s390                  randconfig-2003-20261201    clang-24
s390                  randconfig-2004-20261201    clang-24
s390                  randconfig-2005-20261201    clang-24
s390                  randconfig-2200-20261201    clang-19   smatch
s390                 randconfig-r2100-20261201    gcc-16.2.0 cocci
s390                 randconfig-r2102-20261201    clang-24   cocci
s390                 randconfig-r2104-20261201    clang-24   cocci
s390                 randconfig-r2104-20261201    gcc-12.5.0 cocci
s390                 randconfig-r2105-20261201    gcc-16.2.0 cocci
s390                 randconfig-r2107-20261201    gcc-8.5.0  cocci
s390                 randconfig-r2108-20261201    gcc-16.2.0 cocci
s390                 randconfig-r2109-20261201    gcc-9.5.0  cocci
s390                 randconfig-r2111-20261201    gcc-11.5.0 cocci
s390                 randconfig-r2303-20261201    gcc-16.2.0 sparse
s390                 randconfig-r2304-20261201    gcc-13.5.0 sparse
s390                 randconfig-r2305-20261201    clang-20   sparse
s390                 randconfig-r2306-20261201    clang-24   sparse
s390                 randconfig-r2306-20261201    gcc-11.5.0 sparse
s390                 randconfig-r2309-20261201    gcc-11.5.0 sparse
s390                 randconfig-r2310-20261201    gcc-11.5.0 sparse
s390                 randconfig-r2311-20261201    clang-17   sparse
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                                   defconfig    gcc-14
sh                         edosk7760_defconfig    gcc-16.2.0
sh                             hp6xx_defconfig    clang-24
sh                    randconfig-1000-20261202    gcc-12.5.0
sh                    randconfig-1001-20261202    gcc-12.5.0
sh                    randconfig-2000-20261201    gcc-14.4.0
sh                    randconfig-2001-20261201    gcc-14.4.0
sh                    randconfig-2002-20261201    gcc-14.4.0
sh                    randconfig-2003-20261201    gcc-14.4.0
sh                    randconfig-2004-20261201    gcc-14.4.0
sh                    randconfig-2005-20261201    gcc-14.4.0
sh                    randconfig-2200-20261201    gcc-16.2.0 smatch
sh                   randconfig-r2103-20261201    gcc-11.5.0 cocci
sh                   randconfig-r2104-20261201    clang-24   cocci
sh                   randconfig-r2105-20261201    clang-24   cocci
sh                   randconfig-r2105-20261201    gcc-16.2.0 cocci
sh                   randconfig-r2107-20261201    gcc-9.5.0  cocci
sh                   randconfig-r2109-20261201    gcc-11.5.0 cocci
sh                   randconfig-r2111-20261201    gcc-8.5.0  cocci
sh                           sdk7780_defconfig    clang-20
sh                           sdk7786_defconfig    gcc-16.2.0
sh                    sh7770_generic_defconfig    gcc-16.2.0
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-1000-20261201    gcc-14
sparc                 randconfig-1000-20261202    gcc-13
sparc                 randconfig-1001-20261201    gcc-14
sparc                 randconfig-1001-20261202    gcc-13
sparc                 randconfig-2000-20261201    gcc-13
sparc                 randconfig-2001-20261201    gcc-13
sparc                 randconfig-2200-20261201    gcc-8.5.0  smatch
sparc                randconfig-r2101-20261201    gcc-11.5.0 cocci
sparc                randconfig-r2103-20261201    gcc-12.5.0 cocci
sparc                randconfig-r2106-20261201    gcc-16.2.0 cocci
sparc                randconfig-r2305-20261201    gcc-16.2.0 sparse
sparc                randconfig-r2307-20261201    gcc-8.5.0  sparse
sparc                randconfig-r2311-20261201    gcc-14.4.0 sparse
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-1000-20261201    gcc-14
sparc64               randconfig-1000-20261202    gcc-13
sparc64               randconfig-1001-20261201    gcc-14
sparc64               randconfig-1001-20261202    gcc-13
sparc64               randconfig-2000-20261201    gcc-13
sparc64               randconfig-2001-20261201    gcc-13
sparc64               randconfig-2200-20261201    gcc-9.5.0  smatch
sparc64              randconfig-r2102-20261201    gcc-11.5.0 cocci
sparc64              randconfig-r2301-20261201    gcc-14     sparse
sparc64              randconfig-r2304-20261201    gcc-16.2.0 sparse
sparc64              randconfig-r2307-20261201    clang-17   sparse
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-1000-20261201    gcc-14
um                    randconfig-1000-20261202    gcc-13
um                    randconfig-1001-20261201    gcc-14
um                    randconfig-1001-20261202    gcc-13
um                    randconfig-2000-20261201    gcc-13
um                    randconfig-2001-20261201    gcc-13
um                    randconfig-2200-20261201    gcc-14     smatch
um                   randconfig-r2105-20261201    clang-24   cocci
um                   randconfig-r2106-20261201    gcc-11.5.0 cocci
um                   randconfig-r2106-20261201    gcc-8.5.0  cocci
um                   randconfig-r2303-20261201    gcc-14     sparse
um                            x86_64_defconfig    gcc-14
x86_64                            allmodconfig    clang-22
x86_64                             allnoconfig    clang-24
x86_64                            allyesconfig    clang-22
x86_64      buildonly-randconfig-1000-20261201    clang-22
x86_64      buildonly-randconfig-1000-20261202    gcc-14
x86_64      buildonly-randconfig-1001-20261201    clang-22
x86_64      buildonly-randconfig-1001-20261202    gcc-14
x86_64      buildonly-randconfig-1002-20261201    clang-22
x86_64      buildonly-randconfig-1002-20261202    gcc-14
x86_64      buildonly-randconfig-1003-20261201    clang-22
x86_64      buildonly-randconfig-1003-20261202    gcc-14
x86_64      buildonly-randconfig-1004-20261201    clang-22
x86_64      buildonly-randconfig-1004-20261202    gcc-14
x86_64      buildonly-randconfig-1005-20261201    clang-22
x86_64      buildonly-randconfig-1005-20261202    gcc-14
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                randconfig-1000-20261201    clang-22
x86_64                randconfig-1000-20261202    clang-22
x86_64                randconfig-1001-20261201    clang-22
x86_64                randconfig-1001-20261202    clang-22
x86_64                randconfig-1002-20261201    clang-22
x86_64                randconfig-1002-20261202    clang-22
x86_64                randconfig-1003-20261201    clang-22
x86_64                randconfig-1003-20261202    clang-22
x86_64                randconfig-1004-20261201    clang-22
x86_64                randconfig-1004-20261202    clang-22
x86_64                randconfig-1005-20261201    clang-22
x86_64                randconfig-1005-20261202    clang-22
x86_64                randconfig-2000-20261201    gcc-14
x86_64                randconfig-2001-20261201    gcc-14
x86_64                randconfig-2002-20261201    gcc-14
x86_64                randconfig-2003-20261201    gcc-14
x86_64                randconfig-2004-20261201    gcc-14
x86_64                randconfig-2005-20261201    gcc-14
x86_64                randconfig-2100-20261201    clang-22   cocci
x86_64                randconfig-2101-20261201    clang-22   cocci
x86_64                randconfig-2102-20261201    clang-22   cocci
x86_64                randconfig-2103-20261201    clang-22   cocci
x86_64                randconfig-2104-20261201    clang-22   cocci
x86_64                randconfig-2105-20261201    clang-22   cocci
x86_64                randconfig-2200-20261201    gcc-14     smatch
x86_64                randconfig-2300-20261201    clang-22   sparse
x86_64                randconfig-2301-20261201    clang-22   sparse
x86_64                randconfig-2302-20261201    clang-22   sparse
x86_64               randconfig-r2108-20261201    gcc-9.5.0  cocci
x86_64               randconfig-r2300-20261201    gcc-14     sparse
x86_64               randconfig-r2311-20261201    gcc-11.5.0 sparse
x86_64                                rhel-9.4    clang-22
x86_64                            rhel-9.4-bpf    clang-22
x86_64                            rhel-9.4-bpf    gcc-14
x86_64                           rhel-9.4-func    clang-22
x86_64                     rhel-9.4-kselftests    clang-22
x86_64                          rhel-9.4-kunit    clang-22
x86_64                          rhel-9.4-kunit    gcc-14
x86_64                            rhel-9.4-ltp    clang-22
x86_64                            rhel-9.4-ltp    gcc-14
x86_64                           rhel-9.4-rust    clang-22
x86_64                           rhel-9.4-rust    clang-22
xtensa                             allnoconfig    clang-24
xtensa                            allyesconfig    clang-20
xtensa                   audio_kc705_defconfig    clang-24
xtensa                randconfig-1000-20261201    gcc-14
xtensa                randconfig-1000-20261202    gcc-13
xtensa                randconfig-1001-20261201    gcc-14
xtensa                randconfig-1001-20261202    gcc-13
xtensa                randconfig-2000-20261201    clang-22
xtensa                randconfig-2000-20261202    clang-24
xtensa                randconfig-2001-20261201    clang-22
xtensa                randconfig-2001-20261202    clang-24
xtensa                randconfig-2200-20261201    gcc-10.5.0 smatch
xtensa               randconfig-r2102-20261201    gcc-13.5.0 cocci
xtensa               randconfig-r2102-20261201    gcc-16.2.0 cocci
xtensa               randconfig-r2300-20261201    clang-20   sparse
xtensa               randconfig-r2301-20261201    gcc-16.2.0 sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
