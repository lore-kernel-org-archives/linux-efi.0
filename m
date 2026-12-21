Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797897007;
	b=dbzc6WNTRRmz8fttQLMDRAmVnyETMiseeQh+tGf/Mp4tB66hk18EponfnVHFFjSr8FVT
	 Rn4VGd3522UROjB9hYNHEewkw/nzuXTrgWyRGpuUTT+olQA5PjGBhY4nrZYNsQPdZrD6r
	 xnOolO7UGD4hxKZ9DLfh0fuSIHLwVCukz4uYLWPsgwSOHS0qZmNmxmPKno2B0jQYLU2iC
	 zAUblBTVuSF36Eb64Di+5+Wb8wSp12lilc02a4C9EDHAuI3JzoRaFTloXdOxGx4Ldl+2g
	 exNATtzQK8rnJeW6iGgmVfTfDqK9l82WGysXja/pAczpKb8Wh91b5rDmTtpZCDgHCTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797897007;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=YvGyuUe8Z1/0/05fpfvy+zLWlX2Pyq2SXHIPWjEeo1s=;
	b=QNuJpLHBKikoNAm4yv9grfgL5U7XwrHNuuALow6rj9gapQs6ep4Mn1XNOxxt8FLneE7R
	 dowoa6QE/HNg5zgk8h+p4iDoHbynAtZ1s4/eGq8AYG2nXYJ26snuAcoJmOZNzt1k7OtqA
	 ma2/LNTEyV+RW2Jj6UfRJw3Sk0N6GNH48Yx4T/pKs7i4bEzGfkVcSOfJGFLMdLCDYhR7d
	 XU4WtYJRtG50qdIIDFXUKer/4oH5Kd10QMWyixk1TAwgg63UOhdTau425YW49/nJosj+0
	 S/E0hEPY079p/76WB7gihKmILI6/wALcgODGOjOrM4oPKtwchNbyIwoGcCw+z8cylfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="N5/7W38E";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ECA7606A31A
	for <linux-efi@vger.kernel.org>; Mon, 21 Dec 2026 23:50:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N5/7W38E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A7361F000D9;
	Mon, 21 Dec 2026 23:50:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797897007;
	bh=YvGyuUe8Z1/0/05fpfvy+zLWlX2Pyq2SXHIPWjEeo1s=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=N5/7W38Enk9hNGfLBZcEdXl8RfG/2SV2KXx0n1oL3Y06UeiVpwASol6m8AM9KfwS/
	 l5jIxHlNNZP++t424MDZnfRlXzNNuZLyNFvIfAainmfDVvFgaTqbK3sZx1kHSWNa73
	 rSsiQl2swf8q9hW4HP+KyGmu2tnSXZSxTKy1btnUlmBKtFdlNHvuGxUkuaXgJm+17M
	 5zx0yDazzg8WCO/9yWnOoo5Yb4I0zeiS5XTNjtlNLzt/NCs04hhG4jaPVY/Y+tFS0T
	 2l1fpvctogKUtanIAYhzLFEDmXQ5CyMEcu41+cMzZbLp+Et6H/RrPTC2q3osHc6QAk
	 c2g1Tc9Yl3sNw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FE813808236;
	Mon, 21 Dec 2026 23:50:07 +0000 (UTC)
Subject: Re: [GIT PULL] EFI updates for v7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261221103215.3309442-2-ardb+git@google.com>
References: <20261221103215.3309442-2-ardb+git@google.com>
X-PR-Tracked-List-Id: <linux-efi.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261221103215.3309442-2-ardb+git@google.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/efi/efi.git tags/efi-next-for-v7.5
X-PR-Tracked-Commit-Id: d6ff1d6e0c36b15dd6c2e99cc62aa37c1d1b37aa
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: f842ee9a4a225710c2dab3915e0a953a64a9307e
Message-Id: <179789700601.470419.2657462588376004768.pr-tracker-bot@kernel.org>
Date: Mon, 21 Dec 2026 23:50:06 +0000
To: Ard Biesheuvel <ardb+git@google.com>
Cc: torvalds@linux-foundation.org, linux-efi@vger.kernel.org, Ard Biesheuvel <ardb@kernel.org>
X-Mailing-List: linux-efi@vger.kernel.org
List-Id: <linux-efi.vger.kernel.org>
List-Post: <mailto:linux-efi@vger.kernel.org>
List-Help: <mailto:linux-efi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-efi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-efi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-efi+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Mon, 21 Dec 2026 11:32:13 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/efi/efi.git tags/efi-next-for-v7.5

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/f842ee9a4a225710c2dab3915e0a953a64a9307e

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
