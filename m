Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796243378;
	b=e41T/E7T0wcrKGxou8i5G4VewWf8dN2FZbTKFM7vfRtSNEfKykgmpJNxqA6mIkEXRsw3
	 bJ1Blfka18d+O1i1r0NX5eqpPyV5oxaZfiAEqbAB6bUHexIWA2reob+9o0J1xPt9Elaku
	 pJnwm0OEZCICVDCK3zyYMzT6YW0mie/rgXwNGMsJQCBUWKqJDN8W7Io0chIXU32scmhEm
	 Gedwo+AJWNLKinvPegDbaMm7WZIFTPhf/L5fT+lYzciTJi+6CF3wHRTxYz97jLEE/ekUA
	 FD29oBgnwCFWWnF0GoZU38yNO/JYFGAwtJ/XP8McVxQUWnCpNZQEebVujI0Sci90W1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796243378;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=IjJ4c1jbNLZuoSXXRse977HaxkkPrrNxWd2YZlW82OQ=;
	b=wuIKp5to7msgXkVVx2han16gX0HCJrlueJUrGBhEhQ6r8oARaYGgvLjGgm/GBhpQ1dx8
	 zIXz7Q0OFCX/k40BI/tmuCAaQbA4IVVsxcY+SJpK7822N4b7suoA9sQoYzRppHiorn+Wq
	 xp92IAT9cWiNbpI74Tsibd1EhU92+sJ5/0FpRARRr8foroJ3memvFWSo/4kGqT/SD7SN9
	 lu2TU8TnJYp0feZcLK8qam+L0pis9f0FQPg7VYpPuXjsVnq6eY3PJnx5dd4T9MvEs8uoe
	 3YrnwU06C+ALnmt2UQzKkaHZyim0mp7q7qiDWStblRNwjGzCy0h0cAfeB9BxX33o3fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jsN6xt7z;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C984606A32F
	for <dm-devel@lists.linux.dev>; Wed,  2 Dec 2026 20:29:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C984606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jsN6xt7z
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6bc4867022dso2585449a12.1
        for <dm-devel@lists.linux.dev>; Wed, 02 Dec 2026 12:29:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796243376; x=1796848176; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IjJ4c1jbNLZuoSXXRse977HaxkkPrrNxWd2YZlW82OQ=;
        b=jsN6xt7zaw52EmA7fTtw+fYugfp1ec1u3rmE15MRM9S7wm05lom8/I0H4RuJd+cQjV
         5ux070xePX7AwTQqls9Eiy/+8MEBcNdwHRMf9jKicCtBykH9B+G4+MjUtMZecKzcnVlG
         7yioPW1WjBsvpZxB+mHoGKqnC/XGNqNdFkxyS7R6v11MKpAcdG5Nm9yQuOLMid/jZVSw
         b2RsWr1xetD8aJKt73smqqS45OVp/5PutrThY7jqlm1nOPNaWfhlCrzUmh2b/uoFRO0W
         Ahz18gqPon6gDKMVqCruTTfXDtzHNPI4QHWdxglLLAUKK+CK0d2CjrDllK9K39NF0iny
         CjoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796243376; x=1796848176;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IjJ4c1jbNLZuoSXXRse977HaxkkPrrNxWd2YZlW82OQ=;
        b=OhPz/WIzt4fLUUFJPgisrzr7biGAMfU2s9U8vpt8IFKQiZGFN8fa3pbXdLPPU2kV5H
         rsSruYOW4kr0bJy3ZUBnidP9OWlRLrviyuC9QUlp7UftNtF4JnKqq+hj5AjEZkx7SgDG
         SNIYcBwv34mnFUVz4bqMnhecT0Pr9/74Y+ZddsaMlFnSzRx2hFekbIOd1v157LNv8WRZ
         h1npEYvWv4dAPWIaIOwh+XCvbldYy5tjxVI3hey4ZSI9pVgA+4/amFoop9nnX7NQIcK7
         xVcK+QuBSIDVH/Ki5c0Q7hNXDj6qx/wcrPZY/liovuulHa6KjYOZCqJwHUyPqltnWrQq
         Tvcg==
X-Gm-Message-State: APuU4Z+0K7aMe1YCHOSkuw2m7vx2xIZAAETJL+w8NSz1AetlKQCsKg8F
	H0gDLrWIomqyVwpUdlt5a1o5vpvgM+SFOqOY/Vt6jJXufQzysxaOvDu3
X-Gm-Gg: AZFdTZdVosWAmzFfmvwv8U4HUw5HC58Wib9EvT4C/StV8tpfMs/u8K4QPaNt2gTk9J8
	A6TaO0HqHp9KIGcajuwFw7qDP18OPCG98Z36PPeijbf5hYf+VUuozzoILzgx0JA+uk1baEtzrAN
	WcBkDj+SbMD/2WTo7PLqOoCFXDM/DOqPwq68nChSSfguGjEo68VHavxGutZiour8MjBexBOXSKN
	jjp65OdA18hIiiH3QIs3qwLb9xBFayVrJREjj/HimCAIMr6KrD+Kxa/LtQfxukV8weSr4JhiHNP
	xtPzgH16QrJ/97Dbuwhm0tTNIu+Jvrr3AZufDhQ4GMIMLbQlgZa92yfYPCTubEJtAn+WGx7b4yD
	6KnAb5du3bWJxuYu0KSDriis0/W8lX6ZDMNAvaNYGpTQtpf5Z2NngICSGx77NUxea9RJ/tbY/VS
	6d9jTRV6IGB5gpkmNSQlvj7uxizkvT72rqC1GetlqR9qsaMzIkYhmDLZweormzR8m4KkgqAYA4Z
	6bUPHIPdcdekvGYoViY5YgLujukkAN60WGcf/JWJgtiyiPP/htOmHm3VexEqbqVQ0SoWVjRoTMk
	HxMXY01mXJfLImlz73oSM6JX6DcOku83lmzppC4Zv6ExRyw=
X-Received: by 2002:aa7:da51:0:b0:6af:a64f:bd44 with SMTP id 4fb4d7f45d1cf-6ba37ee193dmr23011065a12.45.1796243376569;
        Wed, 02 Dec 2026 12:29:36 -0800 (PST)
Received: from localhost.localdomain (luna.k.pl. [193.239.59.185])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba36e362bdsm17092163a12.5.2026.12.02.12.29.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 12:29:36 -0800 (PST)
From: Kyrylo Biryuk <illofspeed@gmail.com>
To: dlemoal@kernel.org
Cc: dm-devel@lists.linux.dev,
	agk@redhat.com,
	snitzer@kernel.org,
	mpatocka@redhat.com,
	bmarzins@redhat.com,
	shinichiro.kawasaki@wdc.com,
	hare@suse.de,
	hare@kernel.org,
	song@kernel.org,
	yukuai@fygo.io,
	magiclinan@didiglobal.com,
	xiao@kernel.org,
	john.garry@linux.dev,
	abd.masalkhi@gmail.com,
	linux-block@vger.kernel.org,
	linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 0/1] dm-table: dm-zoned refuses md RAID1/RAID0 as its regular device
Date: Wed,  2 Dec 2026 21:29:34 +0100
Message-ID: <20261202202934.665284-1-illofspeed@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <27d958f1-4ecf-4d54-9dbc-51fd11840625@kernel.org>
References: <20261201121037.366367-1-illofspeed@gmail.com> <27d958f1-4ecf-4d54-9dbc-51fd11840625@kernel.org>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 12/2/26 07:49, Damien Le Moal wrote:
> Strictly speaking, the zone size is *also* an I/O boundary. BIOs are always
> split to not go over a zone boundary.

Thanks, you're right. I reworded it in v2 (sent in this thread): the
point is that the gcd() of a zone size and a regular device's I/O
boundary need not be a zone size.

Thanks,
Kyrylo
