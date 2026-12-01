Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796084468;
	b=DHMtWh68BqhCnZ6ZWw+dd8vGSzKKHPvprImGF/wCpPW7yCkcKpAiynYJob9FvGacd18y
	 FTj8Bu8IVCAPkl+TUQKE3PTk6Q9VNkAWoDFxaHBaELn22mlUiHwQl/EVsL23Mlgkr5wVK
	 npFR0D47h/Mac1dvPXqVgRKm71LAJGvyU3IinNDokCeeBSRMuHCj8GHOu8wkUT2kaD6j5
	 gX95TqTsh6sLAlvah4u4xb7HLPbtmS+HwIQAQ5L1p31uU1mqBIbR8KTGLIGEXEV5sYTzg
	 YvGu6cCbxQa7nnEOE4z0p1xCt7lBHE0T7JH2XxUTr91Xjky7xkVBUq8NO/lCGztPH8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796084468;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=/psJsifU3fhjsL4Vy8xM6E0K2lJvBAvZxLumC/4G/Fs=;
	b=CYBNiBVcPvQoPsz8pkL8BoE3sK6BmErKVbNycOeuewU33xwdu7R/S5YLiC0JeFTgv1m/
	 BrHw2LyaGtAEoalTc9hSHjiLpGq/jebHGq7aIxDypF5pfU/95MuIHjqfXDtwYCD853hFx
	 mgHGGpmrhQH6a76tkM4mF9AEIlHmEaOJEvfA92HDEoRcKWLlr1E6/XmB88eV60AGXW5NT
	 41VBaMepJv9IkGce2Eg3hfAF5WE+tAI3WzNNCjDCQr0pX0o2JeECdNF10y7n2R6i0vnRJ
	 QB6+b6Lgo1FJf0gb3CfGEySBdDc3VCgB2ASTDPySqQsixeG1vi2l/Wi05pG1GeMC9tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="Ft/TKnXe";
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CB38606A320
	for <linux-efi@vger.kernel.org>; Tue,  1 Dec 2026 00:21:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CB38606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ft/TKnXe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796084468; x=1827620468;
  h=date:from:to:cc:subject:message-id;
  bh=/psJsifU3fhjsL4Vy8xM6E0K2lJvBAvZxLumC/4G/Fs=;
  b=Ft/TKnXefQ9BIx5bLUIx2smViotoTpuzG1UpuO1HyctJHmoib8ScpqU/
   x4l5KFlQPYzUHN3rGN6iTw8++2CabiSojkZjPtRL/F08z3iY0n7+4/iJo
   XSkOgwBT0CgpM7bVR+/Wa3/+4jrS+PJgQuDwk4/6VxjJXbOr3wdo9lQHX
   OO1fDkIZhWxcSa77xR2UtA/Hy3i0zc3E6hCvfo6aB3a2okmLCN9eOedh1
   ey8wAo28SzyaT5SN1YdHHt5ZcZMgLC+DOH4ep2ty7f2ps/gbVzoD4bjOA
   HuTuREX5ffM+sjZ/xK795gpotot7rS2rRY+EF+4pksI/1fGiCHqIQCzYT
   A==;
X-CSE-ConnectionGUID: 9zyPNdcXQ3Cc/RAzIPeMEA==
X-CSE-MsgGUID: XnNsMnLXRI+KTdyC2il19g==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4852482"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4852482"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 16:21:07 -0800
X-CSE-ConnectionGUID: sUqF/c8KRDOc1HENue2a3w==
X-CSE-MsgGUID: Buyk4Dz9RcWf5EG9uf6vVA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="12928898"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa004.jf.intel.com with ESMTP; 30 Nov 2026 16:21:05 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYBcE-00000001bpV-2ve6;
	Tue, 01 Dec 2026 00:21:02 +0000
Date: Tue, 01 Dec 2026 08:20:07 +0800
From: kernel test robot <lkp@intel.com>
To: Ard Biesheuvel <ardb@kernel.org>
Cc: linux-efi@vger.kernel.org
Subject: [efi:next] BUILD SUCCESS
 9bb15b6bedd5f4b368f397de9f72627243fa1c68
Message-ID: <20261201082007.w5XsBS3B-lkp@intel.com>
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
branch HEAD: 9bb15b6bedd5f4b368f397de9f72627243fa1c68  efi/zboot: Use ZSTD frame header for uncompressed payload size

elapsed time: 795m

configs tested: 723
configs skipped: 4

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261129    gcc-16.2.0
alpha                 randconfig-2000-20261130    gcc-8.5.0
alpha                 randconfig-2001-20261129    gcc-16.2.0
alpha                 randconfig-2001-20261130    gcc-8.5.0
alpha                 randconfig-2200-20261129    gcc-10.5.0 smatch
alpha                 randconfig-2200-20261130    gcc-14.4.0 smatch
alpha                randconfig-r2101-20261129    gcc-16.2.0 cocci
alpha                randconfig-r2104-20261130    gcc-14     cocci
alpha                randconfig-r2107-20261129    gcc-16.2.0 cocci
alpha                randconfig-r2302-20261129    gcc-10.5.0 sparse
alpha                randconfig-r2304-20261129    gcc-10.5.0 sparse
alpha                randconfig-r2307-20261130    gcc-11.5.0 sparse
alpha                randconfig-r2311-20261130    gcc-11.5.0 sparse
arc                               allmodconfig    clang-24
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arc                           axs103_defconfig    clang-17
arc                                  defconfig    gcc-16.2.0
arc                          haps_hs_defconfig    clang-17
arc                         nsimosci_defconfig    clang-24
arc                   randconfig-1000-20261130    gcc-8.5.0
arc                   randconfig-1000-20261201    clang-24
arc                   randconfig-1001-20261130    gcc-8.5.0
arc                   randconfig-1001-20261201    clang-24
arc                   randconfig-2000-20261129    gcc-10.5.0
arc                   randconfig-2000-20261130    gcc-8.5.0
arc                   randconfig-2001-20261129    gcc-10.5.0
arc                   randconfig-2001-20261130    gcc-8.5.0
arc                   randconfig-2002-20261129    gcc-10.5.0
arc                   randconfig-2002-20261130    gcc-8.5.0
arc                   randconfig-2003-20261129    gcc-10.5.0
arc                   randconfig-2003-20261130    gcc-8.5.0
arc                   randconfig-2004-20261129    gcc-10.5.0
arc                   randconfig-2004-20261130    gcc-8.5.0
arc                   randconfig-2005-20261129    gcc-10.5.0
arc                   randconfig-2005-20261130    gcc-8.5.0
arc                   randconfig-2200-20261129    gcc-10.5.0 smatch
arc                   randconfig-2200-20261130    gcc-14.4.0 smatch
arc                  randconfig-r2100-20261129    gcc-9.5.0  cocci
arc                  randconfig-r2109-20261129    clang-17   cocci
arc                  randconfig-r2110-20261129    gcc-14     cocci
arc                  randconfig-r2111-20261129    gcc-14     cocci
arc                  randconfig-r2111-20261130    gcc-14.4.0 cocci
arc                  randconfig-r2300-20261129    gcc-14.4.0 sparse
arc                  randconfig-r2302-20261129    gcc-13.5.0 sparse
arc                  randconfig-r2306-20261129    clang-24   sparse
arc                  randconfig-r2309-20261130    gcc-11.5.0 sparse
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                         clps711x_defconfig    clang-24
arm                                  defconfig    gcc-16.2.0
arm                              mxs_defconfig    clang-17
arm                   randconfig-1000-20261130    gcc-8.5.0
arm                   randconfig-1000-20261201    clang-24
arm                   randconfig-1001-20261130    gcc-8.5.0
arm                   randconfig-1001-20261201    clang-24
arm                   randconfig-1002-20261130    gcc-8.5.0
arm                   randconfig-1002-20261201    clang-24
arm                   randconfig-1003-20261130    gcc-8.5.0
arm                   randconfig-1003-20261201    clang-24
arm                   randconfig-2000-20261129    gcc-16.2.0
arm                   randconfig-2000-20261130    gcc-8.5.0
arm                   randconfig-2001-20261129    gcc-16.2.0
arm                   randconfig-2001-20261130    gcc-8.5.0
arm                   randconfig-2002-20261129    gcc-16.2.0
arm                   randconfig-2002-20261130    gcc-8.5.0
arm                   randconfig-2200-20261129    clang-17   smatch
arm                   randconfig-2200-20261130    gcc-8.5.0  smatch
arm                  randconfig-r2103-20261130    gcc-8.5.0  cocci
arm                  randconfig-r2302-20261129    clang-22   sparse
arm                  randconfig-r2302-20261130    gcc-8.5.0  sparse
arm                  randconfig-r2305-20261129    gcc-13.5.0 sparse
arm                  randconfig-r2306-20261130    gcc-11.5.0 sparse
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-1000-20261201    gcc-16.2.0
arm64                 randconfig-1001-20261201    gcc-16.2.0
arm64                 randconfig-1002-20261201    gcc-16.2.0
arm64                 randconfig-1003-20261201    gcc-16.2.0
arm64                 randconfig-2000-20261129    gcc-16.2.0
arm64                 randconfig-2000-20261130    gcc-8.5.0
arm64                 randconfig-2001-20261129    gcc-16.2.0
arm64                 randconfig-2001-20261130    gcc-8.5.0
arm64                 randconfig-2002-20261129    gcc-16.2.0
arm64                 randconfig-2002-20261130    gcc-8.5.0
arm64                 randconfig-2200-20261129    gcc-13.5.0 smatch
arm64                 randconfig-2200-20261130    gcc-13.5.0 smatch
arm64                 randconfig-2200-20261201    gcc-8.5.0  smatch
arm64                randconfig-r2102-20261129    gcc-11.5.0 cocci
arm64                randconfig-r2103-20261129    gcc-9.5.0  cocci
arm64                randconfig-r2106-20261129    clang-20   cocci
arm64                randconfig-r2107-20261130    gcc-11.5.0 cocci
arm64                randconfig-r2108-20261130    gcc-8.5.0  cocci
arm64                randconfig-r2109-20261129    gcc-8.5.0  cocci
arm64                randconfig-r2110-20261130    gcc-14.4.0 cocci
arm64                randconfig-r2111-20261129    gcc-8.5.0  cocci
arm64                randconfig-r2300-20261129    gcc-8.5.0  sparse
arm64                randconfig-r2301-20261129    gcc-8.5.0  sparse
arm64                randconfig-r2309-20261129    clang-24   sparse
arm64                randconfig-r2310-20261129    clang-24   sparse
arm64                randconfig-r2310-20261130    gcc-11.5.0 sparse
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-1000-20261201    gcc-16.2.0
csky                  randconfig-1001-20261201    gcc-16.2.0
csky                  randconfig-2000-20261129    gcc-16.2.0
csky                  randconfig-2000-20261130    gcc-8.5.0
csky                  randconfig-2001-20261129    gcc-16.2.0
csky                  randconfig-2001-20261130    gcc-8.5.0
csky                  randconfig-2200-20261129    gcc-16.2.0 smatch
csky                  randconfig-2200-20261130    gcc-16.2.0 smatch
csky                 randconfig-r2101-20261129    gcc-16.2.0 cocci
csky                 randconfig-r2101-20261129    gcc-9.5.0  cocci
csky                 randconfig-r2102-20261129    gcc-8.5.0  cocci
csky                 randconfig-r2104-20261129    gcc-9.5.0  cocci
csky                 randconfig-r2105-20261129    gcc-16.2.0 cocci
csky                 randconfig-r2106-20261129    gcc-8.5.0  cocci
csky                 randconfig-r2107-20261129    clang-17   cocci
csky                 randconfig-r2107-20261129    clang-20   cocci
csky                 randconfig-r2108-20261130    gcc-14.4.0 cocci
csky                 randconfig-r2109-20261129    gcc-14     cocci
csky                 randconfig-r2110-20261129    gcc-16.2.0 cocci
csky                 randconfig-r2304-20261130    gcc-8.5.0  sparse
csky                 randconfig-r2307-20261129    clang-24   sparse
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-1000-20261201    gcc-9.5.0
hexagon               randconfig-1001-20261201    gcc-9.5.0
hexagon               randconfig-2000-20261129    gcc-16.2.0
hexagon               randconfig-2000-20261130    gcc-8.5.0
hexagon               randconfig-2001-20261129    gcc-16.2.0
hexagon               randconfig-2001-20261130    gcc-8.5.0
hexagon               randconfig-2200-20261129    clang-20   smatch
hexagon               randconfig-2200-20261130    clang-19   smatch
hexagon              randconfig-r2102-20261129    gcc-12     cocci
hexagon              randconfig-r2104-20261129    gcc-16.2.0 cocci
hexagon              randconfig-r2107-20261130    gcc-8.5.0  cocci
hexagon              randconfig-r2110-20261129    gcc-8.5.0  cocci
hexagon              randconfig-r2301-20261130    gcc-8.5.0  sparse
hexagon              randconfig-r2304-20261130    clang-24   sparse
hexagon              randconfig-r2305-20261129    clang-22   sparse
hexagon              randconfig-r2306-20261129    clang-17   sparse
hexagon              randconfig-r2307-20261129    clang-20   sparse
hexagon              randconfig-r2308-20261129    gcc-11.5.0 sparse
hexagon              randconfig-r2308-20261129    gcc-14     sparse
hexagon              randconfig-r2308-20261130    gcc-11.5.0 sparse
hexagon              randconfig-r2308-20261130    gcc-12.5.0 sparse
hexagon              randconfig-r2309-20261129    gcc-15.3.0 sparse
hexagon              randconfig-r2311-20261130    gcc-11.5.0 sparse
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386        buildonly-randconfig-1000-20261130    gcc-14
i386        buildonly-randconfig-1000-20261201    clang-22
i386        buildonly-randconfig-1001-20261130    gcc-14
i386        buildonly-randconfig-1001-20261201    clang-22
i386        buildonly-randconfig-1002-20261130    gcc-14
i386        buildonly-randconfig-1002-20261201    clang-22
i386        buildonly-randconfig-1003-20261130    gcc-14
i386        buildonly-randconfig-1003-20261201    clang-22
i386        buildonly-randconfig-1004-20261130    gcc-14
i386        buildonly-randconfig-1004-20261201    clang-22
i386        buildonly-randconfig-1005-20261130    gcc-14
i386        buildonly-randconfig-1005-20261201    clang-22
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-1000-20261201    clang-22
i386                  randconfig-1001-20261201    clang-22
i386                  randconfig-1002-20261201    clang-22
i386                  randconfig-1003-20261201    clang-22
i386                  randconfig-1004-20261201    clang-22
i386                  randconfig-1005-20261201    clang-22
i386                  randconfig-1006-20261201    clang-22
i386                  randconfig-2000-20261129    gcc-14
i386                  randconfig-2000-20261130    gcc-14
i386                  randconfig-2001-20261129    gcc-14
i386                  randconfig-2001-20261130    gcc-14
i386                  randconfig-2002-20261129    gcc-14
i386                  randconfig-2002-20261130    gcc-14
i386                  randconfig-2003-20261129    gcc-14
i386                  randconfig-2003-20261130    gcc-14
i386                  randconfig-2004-20261129    gcc-14
i386                  randconfig-2004-20261130    gcc-14
i386                  randconfig-2005-20261129    gcc-14
i386                  randconfig-2005-20261130    gcc-14
i386                  randconfig-2100-20261129    gcc-14     cocci
i386                  randconfig-2100-20261130    clang-22   cocci
i386                  randconfig-2101-20261129    gcc-14     cocci
i386                  randconfig-2101-20261130    clang-22   cocci
i386                  randconfig-2102-20261129    gcc-14     cocci
i386                  randconfig-2102-20261130    clang-22   cocci
i386                  randconfig-2103-20261129    gcc-14     cocci
i386                  randconfig-2103-20261130    clang-22   cocci
i386                  randconfig-2104-20261129    gcc-14     cocci
i386                  randconfig-2104-20261130    clang-22   cocci
i386                  randconfig-2105-20261129    gcc-14     cocci
i386                  randconfig-2105-20261130    clang-22   cocci
i386                  randconfig-2200-20261129    gcc-14     smatch
i386                  randconfig-2200-20261130    gcc-14     smatch
i386                  randconfig-2300-20261129    clang-22   sparse
i386                  randconfig-2300-20261130    clang-22   sparse
i386                  randconfig-2301-20261129    clang-22   sparse
i386                  randconfig-2301-20261130    clang-22   sparse
i386                  randconfig-2302-20261129    clang-22   sparse
i386                  randconfig-2302-20261130    clang-22   sparse
i386                 randconfig-r2100-20261129    gcc-11.5.0 cocci
i386                 randconfig-r2100-20261130    gcc-14     cocci
i386                 randconfig-r2101-20261130    gcc-14     cocci
i386                 randconfig-r2102-20261129    gcc-16.2.0 cocci
i386                 randconfig-r2102-20261129    gcc-9.5.0  cocci
i386                 randconfig-r2106-20261129    gcc-14     cocci
i386                 randconfig-r2110-20261129    clang-20   cocci
i386                 randconfig-r2300-20261129    clang-22   sparse
i386                 randconfig-r2303-20261129    gcc-16.2.0 sparse
i386                 randconfig-r2303-20261130    clang-24   sparse
i386                 randconfig-r2306-20261129    gcc-11.5.0 sparse
i386                 randconfig-r2306-20261130    gcc-12.5.0 sparse
i386                 randconfig-r2309-20261129    clang-20   sparse
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-24
loongarch             randconfig-1000-20261201    gcc-9.5.0
loongarch             randconfig-1001-20261201    gcc-9.5.0
loongarch             randconfig-2000-20261129    gcc-15.3.0
loongarch             randconfig-2000-20261130    gcc-10.5.0
loongarch             randconfig-2001-20261129    gcc-13.5.0
loongarch             randconfig-2001-20261129    gcc-15.3.0
loongarch             randconfig-2001-20261130    gcc-10.5.0
loongarch             randconfig-2200-20261129    gcc-16.2.0 smatch
loongarch             randconfig-2200-20261130    gcc-16.2.0 smatch
loongarch            randconfig-r2104-20261130    clang-24   cocci
loongarch            randconfig-r2106-20261129    gcc-16.2.0 cocci
loongarch            randconfig-r2106-20261130    gcc-14.4.0 cocci
loongarch            randconfig-r2107-20261129    gcc-14     cocci
loongarch            randconfig-r2108-20261129    clang-20   cocci
loongarch            randconfig-r2111-20261129    gcc-16.2.0 cocci
loongarch            randconfig-r2300-20261129    gcc-13.5.0 sparse
loongarch            randconfig-r2300-20261130    clang-24   sparse
loongarch            randconfig-r2301-20261129    clang-22   sparse
loongarch            randconfig-r2303-20261129    gcc-13.5.0 sparse
loongarch            randconfig-r2305-20261129    gcc-10.5.0 sparse
loongarch            randconfig-r2306-20261129    gcc-15.3.0 sparse
loongarch            randconfig-r2310-20261130    gcc-11.5.0 sparse
loongarch            randconfig-r2310-20261130    gcc-15.3.0 sparse
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                                 defconfig    clang-24
m68k                           multi_defconfig    gcc-16.2.0
m68k                  randconfig-2000-20261129    gcc-16.2.0
m68k                  randconfig-2000-20261130    gcc-8.5.0
m68k                  randconfig-2001-20261129    gcc-16.2.0
m68k                  randconfig-2001-20261130    gcc-8.5.0
m68k                  randconfig-2200-20261129    gcc-8.5.0  smatch
m68k                  randconfig-2200-20261130    gcc-11.5.0 smatch
m68k                 randconfig-r2104-20261130    gcc-14     cocci
m68k                 randconfig-r2104-20261130    gcc-8.5.0  cocci
m68k                 randconfig-r2106-20261130    gcc-8.5.0  cocci
m68k                 randconfig-r2108-20261129    gcc-8.5.0  cocci
m68k                 randconfig-r2109-20261130    gcc-14.4.0 cocci
m68k                 randconfig-r2110-20261130    gcc-11.5.0 cocci
m68k                 randconfig-r2111-20261130    gcc-11.5.0 cocci
m68k                 randconfig-r2300-20261129    gcc-10.5.0 sparse
m68k                 randconfig-r2303-20261130    gcc-8.5.0  sparse
m68k                 randconfig-r2304-20261129    gcc-13.5.0 sparse
m68k                 randconfig-r2304-20261129    gcc-14.4.0 sparse
m68k                 randconfig-r2305-20261129    gcc-14.4.0 sparse
m68k                 randconfig-r2305-20261129    gcc-8.5.0  sparse
m68k                 randconfig-r2307-20261129    gcc-14     sparse
m68k                            virt_defconfig    gcc-16.2.0
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
microblaze            randconfig-2000-20261129    gcc-16.2.0
microblaze            randconfig-2000-20261130    gcc-8.5.0
microblaze            randconfig-2001-20261129    gcc-16.2.0
microblaze            randconfig-2001-20261130    gcc-8.5.0
microblaze            randconfig-2200-20261129    gcc-8.5.0  smatch
microblaze            randconfig-2200-20261130    gcc-14.4.0 smatch
microblaze           randconfig-r2102-20261129    gcc-9.5.0  cocci
microblaze           randconfig-r2104-20261130    gcc-11.5.0 cocci
microblaze           randconfig-r2107-20261129    clang-24   cocci
microblaze           randconfig-r2107-20261129    gcc-8.5.0  cocci
microblaze           randconfig-r2107-20261130    gcc-16.2.0 cocci
microblaze           randconfig-r2308-20261129    gcc-15.3.0 sparse
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                           ath25_defconfig    clang-24
mips                   cavium_octeon_defconfig    gcc-16.2.0
mips                       fuloong2e_defconfig    gcc-16.2.0
mips                            gcw0_defconfig    gcc-16.2.0
mips                   maltasmvp_eva_defconfig    gcc-16.2.0
mips                  randconfig-2000-20261129    clang-24
mips                  randconfig-2000-20261129    gcc-16.2.0
mips                  randconfig-2000-20261130    gcc-16.2.0
mips                  randconfig-2001-20261129    gcc-16.2.0
mips                  randconfig-2001-20261130    gcc-16.2.0
mips                  randconfig-2002-20261129    gcc-10.5.0
mips                  randconfig-2002-20261129    gcc-16.2.0
mips                  randconfig-2002-20261130    gcc-16.2.0
mips                  randconfig-2200-20261129    gcc-12.5.0 smatch
mips                  randconfig-2200-20261130    clang-20   smatch
mips                 randconfig-r2102-20261129    gcc-15.3.0 cocci
mips                 randconfig-r2102-20261130    gcc-14     cocci
mips                 randconfig-r2102-20261130    gcc-8.5.0  cocci
mips                 randconfig-r2108-20261129    clang-24   cocci
mips                 randconfig-r2109-20261129    gcc-9.5.0  cocci
mips                 randconfig-r2300-20261129    gcc-13.5.0 sparse
mips                 randconfig-r2302-20261129    gcc-8.5.0  sparse
mips                 randconfig-r2304-20261129    clang-22   sparse
mips                 randconfig-r2305-20261130    gcc-8.5.0  sparse
mips                 randconfig-r2307-20261129    clang-17   sparse
mips                 randconfig-r2307-20261130    gcc-11.5.0 sparse
mips                 randconfig-r2308-20261129    clang-24   sparse
mips                 randconfig-r2308-20261130    gcc-11.5.0 sparse
mips                 randconfig-r2310-20261129    clang-20   sparse
mips                    sb1250_swarm_defconfig    gcc-16.2.0
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-24
nios2                 randconfig-1000-20261201    gcc-9.5.0
nios2                 randconfig-1001-20261201    gcc-9.5.0
nios2                 randconfig-2000-20261129    gcc-11.5.0
nios2                 randconfig-2000-20261129    gcc-15.3.0
nios2                 randconfig-2000-20261130    gcc-10.5.0
nios2                 randconfig-2001-20261129    gcc-15.3.0
nios2                 randconfig-2001-20261129    gcc-8.5.0
nios2                 randconfig-2001-20261130    gcc-10.5.0
nios2                 randconfig-2200-20261129    gcc-8.5.0  smatch
nios2                 randconfig-2200-20261130    gcc-11.5.0 smatch
nios2                randconfig-r2100-20261129    gcc-16.2.0 cocci
nios2                randconfig-r2105-20261129    gcc-11.5.0 cocci
nios2                randconfig-r2105-20261130    gcc-14     cocci
nios2                randconfig-r2105-20261130    gcc-8.5.0  cocci
nios2                randconfig-r2109-20261130    gcc-16.2.0 cocci
nios2                randconfig-r2109-20261130    gcc-8.5.0  cocci
nios2                randconfig-r2110-20261130    gcc-8.5.0  cocci
nios2                randconfig-r2111-20261129    gcc-9.5.0  cocci
nios2                randconfig-r2306-20261129    clang-20   sparse
nios2                randconfig-r2309-20261129    gcc-11.5.0 sparse
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
openrisc                             defconfig    gcc-16.2.0
openrisc                   or1klitex_defconfig    clang-17
openrisc                   or1klitex_defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261129    gcc-16.2.0
openrisc              randconfig-2000-20261130    gcc-16.2.0
openrisc              randconfig-2001-20261129    gcc-14.4.0
openrisc              randconfig-2001-20261129    gcc-16.2.0
openrisc              randconfig-2001-20261130    gcc-16.2.0
openrisc              randconfig-2002-20261129    gcc-16.2.0
openrisc              randconfig-2002-20261130    gcc-16.2.0
openrisc              randconfig-2200-20261129    gcc-16.2.0 smatch
openrisc              randconfig-2200-20261130    gcc-16.2.0 smatch
openrisc             randconfig-r2100-20261129    gcc-12     cocci
openrisc             randconfig-r2101-20261129    gcc-15.3.0 cocci
openrisc             randconfig-r2101-20261129    gcc-9.5.0  cocci
openrisc             randconfig-r2101-20261130    clang-24   cocci
openrisc             randconfig-r2101-20261130    gcc-14     cocci
openrisc             randconfig-r2102-20261129    gcc-16.2.0 cocci
openrisc             randconfig-r2103-20261129    gcc-11.5.0 cocci
openrisc             randconfig-r2105-20261129    gcc-9.5.0  cocci
openrisc             randconfig-r2111-20261129    clang-24   cocci
openrisc             randconfig-r2302-20261129    gcc-14.4.0 sparse
openrisc             randconfig-r2302-20261129    gcc-16.2.0 sparse
openrisc             randconfig-r2306-20261130    gcc-11.5.0 sparse
openrisc             randconfig-r2310-20261129    gcc-11.5.0 sparse
parisc                            alldefconfig    gcc-16.2.0
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                               defconfig    gcc-16.2.0
parisc                randconfig-1000-20261201    gcc-12.5.0
parisc                randconfig-1001-20261201    gcc-12.5.0
parisc                randconfig-2000-20261129    gcc-14.4.0
parisc                randconfig-2000-20261129    gcc-15.3.0
parisc                randconfig-2000-20261130    gcc-10.5.0
parisc                randconfig-2001-20261129    gcc-15.3.0
parisc                randconfig-2001-20261129    gcc-16.2.0
parisc                randconfig-2001-20261130    gcc-10.5.0
parisc                randconfig-2200-20261129    gcc-12.5.0 smatch
parisc               randconfig-r2105-20261129    gcc-8.5.0  cocci
parisc               randconfig-r2105-20261129    gcc-9.5.0  cocci
parisc               randconfig-r2106-20261130    gcc-11.5.0 cocci
parisc               randconfig-r2109-20261129    gcc-16.2.0 cocci
parisc               randconfig-r2110-20261129    clang-17   cocci
parisc               randconfig-r2301-20261129    gcc-16.2.0 sparse
parisc               randconfig-r2309-20261130    gcc-15.3.0 sparse
parisc64                             defconfig    clang-24
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc                        ebony_defconfig    clang-17
powerpc                      ep8248e_defconfig    clang-24
powerpc                         icon_defconfig    gcc-16.2.0
powerpc                  linkstation_defconfig    gcc-16.2.0
powerpc                  mpc8313_rdb_defconfig    gcc-16.2.0
powerpc                     mvme5100_defconfig    gcc-16.2.0
powerpc                       pmac32_defconfig    clang-24
powerpc                        ppc64_defconfig    clang-24
powerpc               randconfig-1000-20261201    gcc-12.5.0
powerpc               randconfig-1001-20261201    gcc-12.5.0
powerpc               randconfig-2000-20261129    gcc-13.5.0
powerpc               randconfig-2000-20261130    gcc-11.5.0
powerpc               randconfig-2001-20261129    gcc-13.5.0
powerpc               randconfig-2001-20261130    gcc-11.5.0
powerpc               randconfig-2002-20261129    gcc-13.5.0
powerpc               randconfig-2002-20261130    gcc-11.5.0
powerpc               randconfig-2200-20261130    clang-24   smatch
powerpc              randconfig-r2100-20261129    gcc-15.3.0 cocci
powerpc              randconfig-r2101-20261129    gcc-8.5.0  cocci
powerpc              randconfig-r2103-20261130    gcc-14     cocci
powerpc              randconfig-r2105-20261130    gcc-14     cocci
powerpc              randconfig-r2108-20261129    clang-17   cocci
powerpc              randconfig-r2303-20261129    gcc-8.5.0  sparse
powerpc              randconfig-r2306-20261130    gcc-15.3.0 sparse
powerpc              randconfig-r2308-20261129    clang-20   sparse
powerpc              randconfig-r2311-20261129    gcc-11.5.0 sparse
powerpc                   storcenter_defconfig    clang-24
powerpc                      taishan_defconfig    clang-17
powerpc                         warp_defconfig    gcc-16.2.0
powerpc64             randconfig-1000-20261201    gcc-12.5.0
powerpc64             randconfig-1001-20261201    gcc-12.5.0
powerpc64             randconfig-2000-20261129    gcc-13.5.0
powerpc64             randconfig-2000-20261130    gcc-11.5.0
powerpc64             randconfig-2001-20261129    gcc-13.5.0
powerpc64             randconfig-2001-20261130    gcc-11.5.0
powerpc64             randconfig-2002-20261129    gcc-13.5.0
powerpc64             randconfig-2002-20261130    gcc-11.5.0
powerpc64             randconfig-2200-20261129    clang-24   smatch
powerpc64             randconfig-2200-20261130    gcc-10.5.0 smatch
powerpc64            randconfig-r2100-20261130    gcc-11.5.0 cocci
powerpc64            randconfig-r2103-20261130    gcc-11.5.0 cocci
powerpc64            randconfig-r2104-20261129    gcc-11.5.0 cocci
powerpc64            randconfig-r2104-20261129    gcc-12     cocci
powerpc64            randconfig-r2105-20261130    clang-24   cocci
powerpc64            randconfig-r2108-20261129    gcc-9.5.0  cocci
powerpc64            randconfig-r2300-20261130    gcc-8.5.0  sparse
powerpc64            randconfig-r2301-20261129    gcc-10.5.0 sparse
powerpc64            randconfig-r2301-20261129    gcc-13.5.0 sparse
powerpc64            randconfig-r2303-20261129    gcc-10.5.0 sparse
powerpc64            randconfig-r2308-20261129    clang-17   sparse
powerpc64            randconfig-r2310-20261130    gcc-11.5.0 sparse
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                 randconfig-1000-20261201    gcc-16.2.0
riscv                 randconfig-1001-20261201    gcc-16.2.0
riscv                 randconfig-2000-20261129    gcc-13.5.0
riscv                 randconfig-2000-20261130    gcc-15.3.0
riscv                 randconfig-2001-20261129    gcc-13.5.0
riscv                 randconfig-2001-20261130    gcc-15.3.0
riscv                 randconfig-2002-20261129    gcc-13.5.0
riscv                 randconfig-2002-20261130    gcc-15.3.0
riscv                 randconfig-2003-20261129    gcc-13.5.0
riscv                 randconfig-2003-20261130    gcc-15.3.0
riscv                 randconfig-2004-20261129    gcc-13.5.0
riscv                 randconfig-2004-20261130    gcc-15.3.0
riscv                 randconfig-2005-20261129    gcc-13.5.0
riscv                 randconfig-2005-20261130    gcc-15.3.0
riscv                 randconfig-2200-20261129    clang-24   smatch
riscv                 randconfig-2200-20261130    gcc-8.5.0  smatch
riscv                randconfig-r2100-20261129    gcc-8.5.0  cocci
riscv                randconfig-r2103-20261129    gcc-12     cocci
riscv                randconfig-r2103-20261129    gcc-16.2.0 cocci
riscv                randconfig-r2104-20261129    gcc-8.5.0  cocci
riscv                randconfig-r2105-20261129    gcc-15.3.0 cocci
riscv                randconfig-r2106-20261129    clang-24   cocci
riscv                randconfig-r2106-20261129    gcc-8.5.0  cocci
riscv                randconfig-r2108-20261129    gcc-8.5.0  cocci
riscv                randconfig-r2111-20261129    gcc-8.5.0  cocci
riscv                randconfig-r2111-20261130    gcc-8.5.0  cocci
riscv                randconfig-r2300-20261129    gcc-16.2.0 sparse
riscv                randconfig-r2302-20261130    clang-24   sparse
riscv                randconfig-r2309-20261129    clang-17   sparse
riscv                randconfig-r2311-20261129    clang-24   sparse
riscv                randconfig-r2311-20261130    gcc-12.5.0 sparse
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-1000-20261201    gcc-16.2.0
s390                  randconfig-1001-20261201    gcc-16.2.0
s390                  randconfig-2000-20261129    gcc-13.5.0
s390                  randconfig-2000-20261130    gcc-8.5.0
s390                  randconfig-2001-20261129    gcc-13.5.0
s390                  randconfig-2001-20261130    gcc-8.5.0
s390                  randconfig-2002-20261129    gcc-13.5.0
s390                  randconfig-2002-20261130    gcc-8.5.0
s390                  randconfig-2003-20261129    gcc-13.5.0
s390                  randconfig-2003-20261130    gcc-8.5.0
s390                  randconfig-2004-20261129    gcc-13.5.0
s390                  randconfig-2004-20261130    gcc-8.5.0
s390                  randconfig-2005-20261129    gcc-13.5.0
s390                  randconfig-2005-20261130    gcc-8.5.0
s390                  randconfig-2200-20261129    clang-24   smatch
s390                  randconfig-2200-20261130    gcc-11.5.0 smatch
s390                 randconfig-r2100-20261130    gcc-8.5.0  cocci
s390                 randconfig-r2101-20261129    gcc-11.5.0 cocci
s390                 randconfig-r2104-20261129    gcc-15.3.0 cocci
s390                 randconfig-r2106-20261129    clang-17   cocci
s390                 randconfig-r2107-20261130    gcc-14.4.0 cocci
s390                 randconfig-r2110-20261130    gcc-16.2.0 cocci
s390                 randconfig-r2111-20261129    clang-17   cocci
s390                 randconfig-r2111-20261130    gcc-16.2.0 cocci
s390                 randconfig-r2301-20261130    clang-24   sparse
s390                 randconfig-r2305-20261129    gcc-13.5.0 sparse
s390                 randconfig-r2308-20261130    gcc-11.5.0 sparse
s390                 randconfig-r2308-20261130    gcc-15.3.0 sparse
s390                 randconfig-r2311-20261129    gcc-15.3.0 sparse
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                          ap325rxa_defconfig    clang-17
sh                                   defconfig    gcc-14
sh                           lboxre2_defconfig    gcc-16.2.0
sh                             migor_defconfig    gcc-16.2.0
sh                    randconfig-1000-20261201    gcc-16.2.0
sh                    randconfig-1001-20261201    gcc-16.2.0
sh                    randconfig-2000-20261129    gcc-16.2.0
sh                    randconfig-2000-20261130    gcc-16.2.0
sh                    randconfig-2001-20261129    gcc-16.2.0
sh                    randconfig-2001-20261130    gcc-16.2.0
sh                    randconfig-2002-20261129    gcc-16.2.0
sh                    randconfig-2002-20261130    gcc-16.2.0
sh                    randconfig-2003-20261129    gcc-16.2.0
sh                    randconfig-2003-20261130    gcc-16.2.0
sh                    randconfig-2004-20261129    gcc-16.2.0
sh                    randconfig-2004-20261130    gcc-16.2.0
sh                    randconfig-2005-20261129    gcc-16.2.0
sh                    randconfig-2005-20261130    gcc-16.2.0
sh                    randconfig-2200-20261129    gcc-10.5.0 smatch
sh                    randconfig-2200-20261130    gcc-16.2.0 smatch
sh                   randconfig-r2100-20261129    gcc-16.2.0 cocci
sh                   randconfig-r2100-20261129    gcc-9.5.0  cocci
sh                   randconfig-r2110-20261129    gcc-8.5.0  cocci
sh                   randconfig-r2110-20261129    gcc-9.5.0  cocci
sh                   randconfig-r2301-20261129    gcc-13.5.0 sparse
sh                   randconfig-r2304-20261129    gcc-13.5.0 sparse
sh                   randconfig-r2306-20261129    gcc-14     sparse
sh                   randconfig-r2307-20261130    gcc-11.5.0 sparse
sh                   randconfig-r2307-20261130    gcc-12.5.0 sparse
sh                   randconfig-r2310-20261129    clang-17   sparse
sh                   randconfig-r2310-20261129    gcc-15.3.0 sparse
sh                           rsk7269_defconfig    clang-24
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-1000-20261130    gcc-8.5.0
sparc                 randconfig-1000-20261201    gcc-14
sparc                 randconfig-1001-20261130    gcc-8.5.0
sparc                 randconfig-1001-20261201    gcc-14
sparc                 randconfig-2000-20261129    clang-24
sparc                 randconfig-2000-20261129    gcc-16.2.0
sparc                 randconfig-2000-20261130    clang-22
sparc                 randconfig-2001-20261129    clang-24
sparc                 randconfig-2001-20261129    gcc-14.4.0
sparc                 randconfig-2001-20261130    clang-22
sparc                 randconfig-2200-20261129    gcc-16.2.0 smatch
sparc                 randconfig-2200-20261130    gcc-14.4.0 smatch
sparc                randconfig-r2104-20261129    gcc-16.2.0 cocci
sparc                randconfig-r2105-20261129    gcc-16.2.0 cocci
sparc                randconfig-r2106-20261129    gcc-9.5.0  cocci
sparc                randconfig-r2108-20261130    gcc-16.2.0 cocci
sparc                randconfig-r2109-20261129    clang-24   cocci
sparc                randconfig-r2305-20261129    gcc-16.2.0 sparse
sparc                randconfig-r2305-20261130    clang-24   sparse
sparc                randconfig-r2309-20261130    gcc-12.5.0 sparse
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-1000-20261130    gcc-8.5.0
sparc64               randconfig-1000-20261201    gcc-14
sparc64               randconfig-1001-20261130    gcc-8.5.0
sparc64               randconfig-1001-20261201    gcc-14
sparc64               randconfig-2000-20261129    clang-24
sparc64               randconfig-2000-20261129    gcc-8.5.0
sparc64               randconfig-2000-20261130    clang-22
sparc64               randconfig-2001-20261129    clang-24
sparc64               randconfig-2001-20261130    clang-22
sparc64               randconfig-2200-20261129    gcc-15.3.0 smatch
sparc64               randconfig-2200-20261130    clang-24   smatch
sparc64               randconfig-2200-20261201    gcc-9.5.0  smatch
sparc64              randconfig-r2105-20261130    gcc-11.5.0 cocci
sparc64              randconfig-r2107-20261129    gcc-8.5.0  cocci
sparc64              randconfig-r2109-20261129    gcc-8.5.0  cocci
sparc64              randconfig-r2109-20261130    gcc-11.5.0 cocci
sparc64              randconfig-r2111-20261129    clang-20   cocci
sparc64              randconfig-r2303-20261129    gcc-14.4.0 sparse
sparc64              randconfig-r2307-20261129    gcc-11.5.0 sparse
sparc64              randconfig-r2310-20261129    gcc-14     sparse
sparc64              randconfig-r2311-20261129    clang-20   sparse
um                                alldefconfig    clang-17
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-1000-20261130    gcc-8.5.0
um                    randconfig-1000-20261201    gcc-14
um                    randconfig-1001-20261130    gcc-8.5.0
um                    randconfig-1001-20261201    gcc-14
um                    randconfig-2000-20261129    clang-24
um                    randconfig-2000-20261129    gcc-14
um                    randconfig-2000-20261130    clang-22
um                    randconfig-2001-20261129    clang-20
um                    randconfig-2001-20261129    clang-24
um                    randconfig-2001-20261130    clang-22
um                    randconfig-2200-20261129    gcc-14     smatch
um                    randconfig-2200-20261130    clang-17   smatch
um                   randconfig-r2100-20261130    clang-24   cocci
um                   randconfig-r2101-20261129    gcc-12     cocci
um                   randconfig-r2101-20261130    gcc-11.5.0 cocci
um                   randconfig-r2101-20261130    gcc-8.5.0  cocci
um                   randconfig-r2102-20261130    clang-24   cocci
um                   randconfig-r2103-20261129    gcc-15.3.0 cocci
um                   randconfig-r2103-20261129    gcc-9.5.0  cocci
um                   randconfig-r2105-20261129    gcc-12     cocci
um                   randconfig-r2303-20261129    clang-22   sparse
um                   randconfig-r2304-20261129    gcc-8.5.0  sparse
um                   randconfig-r2311-20261130    gcc-11.5.0 sparse
um                            x86_64_defconfig    gcc-14
x86_64                            allmodconfig    clang-22
x86_64                             allnoconfig    clang-24
x86_64                            allyesconfig    clang-22
x86_64      buildonly-randconfig-1000-20261201    clang-22
x86_64      buildonly-randconfig-1001-20261201    clang-22
x86_64      buildonly-randconfig-1002-20261201    clang-22
x86_64      buildonly-randconfig-1003-20261201    clang-22
x86_64      buildonly-randconfig-1004-20261201    clang-22
x86_64      buildonly-randconfig-1005-20261201    clang-22
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                randconfig-1000-20261201    clang-22
x86_64                randconfig-1001-20261201    clang-22
x86_64                randconfig-1002-20261201    clang-22
x86_64                randconfig-1003-20261201    clang-22
x86_64                randconfig-1004-20261201    clang-22
x86_64                randconfig-1005-20261201    clang-22
x86_64                randconfig-2000-20261129    gcc-14
x86_64                randconfig-2000-20261130    gcc-14
x86_64                randconfig-2001-20261129    gcc-14
x86_64                randconfig-2001-20261130    gcc-14
x86_64                randconfig-2002-20261129    gcc-14
x86_64                randconfig-2002-20261130    gcc-14
x86_64                randconfig-2003-20261129    gcc-14
x86_64                randconfig-2003-20261130    gcc-14
x86_64                randconfig-2004-20261129    gcc-14
x86_64                randconfig-2004-20261130    gcc-14
x86_64                randconfig-2005-20261129    gcc-14
x86_64                randconfig-2005-20261130    gcc-14
x86_64                randconfig-2100-20261129    gcc-14     cocci
x86_64                randconfig-2100-20261130    clang-22   cocci
x86_64                randconfig-2101-20261129    gcc-14     cocci
x86_64                randconfig-2101-20261130    clang-22   cocci
x86_64                randconfig-2102-20261129    gcc-14     cocci
x86_64                randconfig-2102-20261130    clang-22   cocci
x86_64                randconfig-2103-20261129    gcc-14     cocci
x86_64                randconfig-2103-20261130    clang-22   cocci
x86_64                randconfig-2104-20261129    gcc-14     cocci
x86_64                randconfig-2104-20261130    clang-22   cocci
x86_64                randconfig-2105-20261129    gcc-14     cocci
x86_64                randconfig-2105-20261130    clang-22   cocci
x86_64                randconfig-2200-20261129    gcc-14     smatch
x86_64                randconfig-2200-20261130    gcc-14     smatch
x86_64                randconfig-2300-20261129    clang-22   sparse
x86_64                randconfig-2300-20261130    clang-22   sparse
x86_64                randconfig-2301-20261129    clang-22   sparse
x86_64                randconfig-2301-20261130    clang-22   sparse
x86_64                randconfig-2302-20261129    clang-22   sparse
x86_64                randconfig-2302-20261130    clang-22   sparse
x86_64               randconfig-r2102-20261130    gcc-14     cocci
x86_64               randconfig-r2103-20261130    clang-24   cocci
x86_64               randconfig-r2103-20261130    gcc-14     cocci
x86_64               randconfig-r2104-20261129    gcc-9.5.0  cocci
x86_64               randconfig-r2106-20261130    gcc-16.2.0 cocci
x86_64               randconfig-r2107-20261129    gcc-9.5.0  cocci
x86_64               randconfig-r2108-20261129    gcc-14     cocci
x86_64               randconfig-r2109-20261129    clang-20   cocci
x86_64               randconfig-r2301-20261129    gcc-14.4.0 sparse
x86_64               randconfig-r2302-20261129    gcc-13.5.0 sparse
x86_64               randconfig-r2304-20261129    gcc-16.2.0 sparse
x86_64               randconfig-r2307-20261130    gcc-15.3.0 sparse
x86_64               randconfig-r2311-20261129    gcc-14     sparse
x86_64               randconfig-r2311-20261130    gcc-15.3.0 sparse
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
xtensa                randconfig-1000-20261130    gcc-8.5.0
xtensa                randconfig-1000-20261201    gcc-14
xtensa                randconfig-1001-20261130    gcc-8.5.0
xtensa                randconfig-1001-20261201    gcc-14
xtensa                randconfig-2000-20261129    gcc-16.2.0
xtensa                randconfig-2000-20261130    gcc-8.5.0
xtensa                randconfig-2001-20261129    gcc-16.2.0
xtensa                randconfig-2001-20261130    gcc-8.5.0
xtensa                randconfig-2200-20261129    gcc-16.2.0 smatch
xtensa                randconfig-2200-20261130    gcc-8.5.0  smatch
xtensa               randconfig-r2102-20261130    gcc-11.5.0 cocci
xtensa               randconfig-r2103-20261129    gcc-16.2.0 cocci
xtensa               randconfig-r2103-20261129    gcc-8.5.0  cocci
xtensa               randconfig-r2108-20261129    gcc-16.2.0 cocci
xtensa               randconfig-r2108-20261130    gcc-11.5.0 cocci
xtensa               randconfig-r2110-20261129    clang-24   cocci
xtensa               randconfig-r2307-20261129    gcc-15.3.0 sparse
xtensa               randconfig-r2309-20261129    gcc-14     sparse
xtensa               randconfig-r2309-20261130    gcc-11.5.0 sparse
xtensa               randconfig-r2310-20261130    gcc-12.5.0 sparse
xtensa               randconfig-r2311-20261129    clang-17   sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
