Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795886780;
	b=2rPEkLOYmsxHHJC1reIwBTZF4rDjZ6QYF+4DcfJYCOGK7ITg2GIqQNN70rNJDa+5+MCG
	 +lyiVKWJH8sXFXyE1qc1Uz2ucgpnGfdyGR+3ow4RnY417VmuAoMWvMFvv+BYod1WdbBrX
	 r01zwSr5XcaOxb1PQFdj/VYOhpqngylGIk+NkS68b6FU4iKitLTfDzJxPwIlQhx6JWKrz
	 sHW10d7XhN2i8wkGdLfPnbp7/szVx11v7u/svV6FZ9zp7s6w1EvAv7Ds7faKtwx7VVU0C
	 8pK4J5pvc1arQwLhRiy6jCKRw+a+t4HtLhUsmrTWvL0xDWm3wd3aH+hS0lzYcJZLueQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795886780;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=HeDS99AYlTUgdih8QWg2gCi83rJB60cT8OtRNoAObP4=;
	b=i6JBz6cYQZjMHuYj8t75H3hz+/qnjS86DuPj02AXx0W3hFWtdYrr/fSlg8xatEWMTamL
	 rXF4DZ2DyMVbgF77dpL5WtI2g272o7fxdNsKYq5TUAfb+qGfC1VtIYhJoGgwFNBHI6NjN
	 g0xEUypYJeSHwJb+wbsgQlwYB0mQCP0t8z0TDxWHH8lt+Uy1yAJmfhRpMFZqZYHosgd9p
	 zHqgbwj1UYZoJAZSUdToxde4QdA+XeCjcHdCLQmJoEAxfNb0ABV2uEKiFy93I2LQl0BFk
	 MhiW2ev+L3nFG7EnpOd54qoMWsX4mopAGja90HfZeg/02VWOnU7Z+O+CoCKyPRAtOpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ajK/ZRo1";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B32C606A321
	for <linux-efi@vger.kernel.org>; Sat, 28 Nov 2026 17:26:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ajK/ZRo1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0316F1F0089A;
	Sat, 28 Nov 2026 17:26:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795886780;
	bh=HeDS99AYlTUgdih8QWg2gCi83rJB60cT8OtRNoAObP4=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=ajK/ZRo1LqX5pOH+MtSFn7Cz6Ndt4LTh0ZSCdIpTHwj90rpALRxhd72Q0fXlq0HCa
	 2dVaFdvapDDd36vGJA8Dcf4gyLvS2NytNfmLGPOV9v8TWCvRHzk7HSv20Wg+kFyya4
	 aIge5vtjFhzTZZ1GnxmZ8QzqBBx/NaQdOXnatZ/X8RTXNcSRNWPE+phEt/KYrLCkCG
	 jWuiB7pXNhcwS6PNeY8cnav6oEtDYWGowFn04V41hPwtvnaROEwVHOj1fLHpHrVM31
	 pVl9tsKH/11EYIVBn8p6pBC9Q3Cog93/lWbNvHb8b7kz2MXk/RyPa888cGRU25YpC8
	 Z/86wrM8sQxiA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id EB8D6392B1C5;
	Sat, 28 Nov 2026 17:26:19 +0000 (UTC)
Subject: Re: [GIT PULL] EFI fixes for v7.4 #1
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261128165533.3285259-2-ardb+git@google.com>
References: <20261128165533.3285259-2-ardb+git@google.com>
X-PR-Tracked-List-Id: <linux-efi.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261128165533.3285259-2-ardb+git@google.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/efi/efi.git tags/efi-fixes-for-v7.4-1
X-PR-Tracked-Commit-Id: e2b2ab0409f9725d9db4a3c1a9182329d46eeb42
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: f93eb7cfc4bfa5d46340f360873726e3e77f2365
Message-Id: <179588677853.1993961.1894456524056764588.pr-tracker-bot@kernel.org>
Date: Sat, 28 Nov 2026 17:26:18 +0000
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

The pull request you sent on Sat, 28 Nov 2026 17:55:34 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/efi/efi.git tags/efi-fixes-for-v7.4-1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/f93eb7cfc4bfa5d46340f360873726e3e77f2365

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
